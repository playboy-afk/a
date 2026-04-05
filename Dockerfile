FROM ubuntu:20.04

# এনভায়রনমেন্ট সেটআপ
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Dhaka

# প্রয়োজনীয় এবং হালকা ওজনের প্যাকেজ ইনস্টল (LXDE অনেক ফাস্ট)
RUN apt-get update && apt-get install -y \
    lxde \
    xrdp \
    sudo \
    dbus-x11 \
    x11-xserver-utils \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# ইউজার তৈরি (User: user, Pass: Arafat)
RUN useradd -m -s /bin/bash user && \
    echo "user:Arafat" | chpasswd && \
    adduser user sudo

# XRDp কনফিগারেশন (ফাস্ট সেশন লোডিং)
RUN echo "lxsession -s LXDE -e LXDE" > /home/user/.xsession && \
    chown user:user /home/user/.xsession

# পারফরম্যান্স বুস্ট করার জন্য xrdp সেটিংস টিউন করা
RUN sed -i 's/max_bpp=32/max_bpp=16/' /etc/xrdp/xrdp.ini && \
    sed -i 's/xserverbpp=24/xserverbpp=16/' /etc/xrdp/xrdp.ini

# পোর্ট এক্সপোজ
EXPOSE 3389

# সার্ভিস স্টার্ট
CMD service dbus start && /usr/sbin/xrdp-sessvc & /usr/sbin/xrdp -n

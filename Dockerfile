FROM ubuntu:20.04

# ইন্টারঅ্যাক্টিভ প্রম্পট এড়ানোর জন্য
ENV DEBIAN_FRONTEND=noninteractive

# প্রয়োজনীয় প্যাকেজ ইনস্টল করা
RUN apt-get update && apt-get install -y \
    xfce4 \
    xfce4-goodies \
    xrdp \
    sudo \
    bash

# ইউজার তৈরি এবং পাসওয়ার্ড 'Arafat' সেট করা
RUN useradd -m -s /bin/bash user && echo "user:Arafat" | chpasswd && adduser user sudo

# xrdp কনফিগারেশন
RUN echo "startxfce4" > /home/user/.xsession
RUN chown user:user /home/user/.xsession

# পোর্ট এক্সপোজ করা
EXPOSE 3389

# xrdp স্টার্ট করা
CMD ["xrdp", "-n"]

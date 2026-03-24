FROM ubuntu:24.04

RUN apt update && apt install -y openssh-server python3 sudo nginx python3-pip python3-six

RUN useradd -ms /bin/bash ansible \
    && echo 'ansible:ansible' | chpasswd \
    && adduser ansible sudo \
    && echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

RUN mkdir /var/run/sshd

RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
RUN sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Importantísimo para permitir que Nginx corra en foreground sin systemd
RUN echo "daemon off;" >> /etc/nginx/nginx.conf

EXPOSE 22
EXPOSE 80

# Arranca nginx + sshd
CMD service nginx start && /usr/sbin/sshd -D
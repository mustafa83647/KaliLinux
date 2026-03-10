# الخطوة 1: سحب النسخة الرسمية الأحدث من كالي لينكس
FROM kalilinux/kali-rolling

# الخطوة 2: تحديث النظام وتثبيت الأدوات الأساسية (بدون ttyd هنا)
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    curl \
    git \
    wget \
    sudo \
    build-essential \
    python3 \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# الخطوة 3: تحميل أداة ttyd الجاهزة من المطور مباشرة وإعطائها صلاحية التشغيل
RUN curl -Lo /usr/local/bin/ttyd https://github.com/tsl0922/ttyd/releases/download/1.7.7/ttyd.x86_64 && \
    chmod +x /usr/local/bin/ttyd

# الخطوة 4: تحديد المنفذ الذي تتطلبه منصة Hugging Face
EXPOSE 7860

# الخطوة 5: تشغيل أداة ttyd
CMD ["ttyd", "-p", "7860", "-W", "bash"]

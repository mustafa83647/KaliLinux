# الخطوة 1: سحب النسخة الرسمية الأحدث من كالي لينكس
FROM kalilinux/kali-rolling

# الخطوة 2: تحديث النظام وتثبيت الأدوات الأساسية
# نستخدم DEBIAN_FRONTEND لمنع النظام من طلب إدخال يدوي أثناء التثبيت
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
    curl \
    git \
    wget \
    sudo \
    ttyd \
    build-essential \
    python3 \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# الخطوة 3: تحديد المنفذ الذي تتطلبه منصة Hugging Face لتعمل المساحة
EXPOSE 7860

# الخطوة 4: تشغيل أداة ttyd
# هذه الأداة السحرية هي التي ستأخذ سطر أوامر كالي وتعرضه كصفحة ويب تفاعلية في متصفحك
CMD ["ttyd", "-p", "7860", "-W", "bash"]

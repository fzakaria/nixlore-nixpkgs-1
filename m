From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [Backport release-24.05] telegram-desktop: 5.1.7 -> 5.6.3, _64gram: 1.1.22 -> 1.1.43
Date: Wed, 18 Sep 2024 12:55:00 +0000
Message-ID: <342783.r2312602954@nixpkgs.nixlore.dev>
In-Reply-To: <342783@nixpkgs.nixlore.dev>
References: <342783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342783#pullrequestreview-2312602954
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux with wayland and it segfaults with 

```
qt.qpa.wayland: EGL not available
Cannot find EGLConfig, returning null config
Segmentation fault (core dumped)
```

If running a second time, the application starts, asking to keep OpenGL disabled: ![2024-09-18T14:51:18,360963895+02:00](https://github.com/user-attachments/assets/f47b5b38-8354-4767-bef9-3b9d9d7da992)

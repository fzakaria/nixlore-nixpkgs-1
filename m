From: "fractal-l" <fractal-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: WebApp crashes whole app
Date: Thu, 25 Sep 2025 19:14:26 +0000
Message-ID: <424868.c3335596160@nixpkgs.nixlore.dev>
In-Reply-To: <424868@nixpkgs.nixlore.dev>
References: <424868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424868#issuecomment-3335596160
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like you folks messed multiple bugs up.
> 
> The linked thread claims this is fixed in NVIDIA drivers 545.

i not sure about that... im using 575 and crash is not occuring
but (!) im getting blank window and this log
`Failed to create GBM buffer of size 518x796: Invalid argument`

> The only reliable options on Wayland are:
>
> 1. Apply the Qt patch
> 2. Launch via Xwayland with QT_QPA_PLATFORM=xcb

I'm using x11 (as said above, getting blank window)

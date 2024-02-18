From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrescue: init at 0.9.8
Date: Sun, 18 Feb 2024 09:52:13 +0000
Message-ID: <289546.c1951059221@nixpkgs.nixlore.dev>
In-Reply-To: <289546@nixpkgs.nixlore.dev>
References: <289546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289546#issuecomment-1951059221
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other things that seem "problematic" and I'm uncertain on how to address are:
> 
>     * Use of `USBDEVFS_RESET` request with ioctl(2)
> 
>     * Use of `open64` and `lseek64`

can just use open and lseek on darwin. and defined  HAVE_USBRESET to 0 so not usb reset not used on darwin.

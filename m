From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: map kernel make flags to what zfs expects
Date: Thu, 28 Aug 2025 08:21:07 +0000
Message-ID: <408433.c3232453392@nixpkgs.nixlore.dev>
In-Reply-To: <408433@nixpkgs.nixlore.dev>
References: <408433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408433#issuecomment-3232453392
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais sorry but that's not what i meant. maybe i wasn't clear. just like you need to set `KERNEL_CC` for zfs to what `CC` was set to while the kernel was being built. you need to set `CC` for zfs to what `HOSTCC` was. 

`CC` is used to build user space tools, whereas `KERNEL_CC` is used to build the kernel module.

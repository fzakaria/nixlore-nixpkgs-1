From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Static version of `noto-cjk`
Date: Sat, 02 Nov 2024 23:45:18 +0000
Message-ID: <351244.c2453226923@nixpkgs.nixlore.dev>
In-Reply-To: <351244@nixpkgs.nixlore.dev>
References: <351244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351244#issuecomment-2453226923
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`noto-cjk` also include `noto-fonts-cjk-sans`.
I tried `overrideAttrs` to test both `Serif` and `Sans` but unsucessful.
I think I am unable to override tho original `sparseCheckout` to download `Serif/OTC` and `Sans/OTC`.
It would be great if you also init `noto-fonts-cjk-sans-static` as well.
Thanks!

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libcairo.so.2: undefined symbol: pixman_image_set_dither
Date: Fri, 25 Oct 2024 18:24:33 +0000
Message-ID: <351023.c2438545914@nixpkgs.nixlore.dev>
In-Reply-To: <351023@nixpkgs.nixlore.dev>
References: <351023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351023#issuecomment-2438545914
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvidia-vaapi-driver` in `extraPackages32` needs to come from `pkgs.pkgsi686Linux` as well.

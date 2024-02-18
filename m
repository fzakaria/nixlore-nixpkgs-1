From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.bitsandbytes: 0.41.0 -> 0.42.0
Date: Sun, 18 Feb 2024 21:52:06 +0000
Message-ID: <289763.rc1493854129@nixpkgs.nixlore.dev>
In-Reply-To: <289763.patch.a3665a7c1449@nixpkgs.nixlore.dev>
References: <289763@nixpkgs.nixlore.dev> <289763.patch.a3665a7c1449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289763#discussion_r1493854129
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -88,8 +96,9 @@ buildPythonPackage {
>    ];
>  
>    meta = with lib; {
> -    homepage = "https://github.com/TimDettmers/bitsandbytes";
>      description = "8-bit CUDA functions for PyTorch";
> +    homepage = "https://github.com/TimDettmers/bitsandbytes";
> +    changelog = "https://github.com/TimDettmers/bitsandbytes/releases/tag/${VERSION}";

Should be `${version}`

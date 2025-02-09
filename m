From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump armTrustedFirmware and use upstream source for the RK3588 platform
Date: Sun, 09 Feb 2025 13:30:47 +0000
Message-ID: <378215.rc1948106798@nixpkgs.nixlore.dev>
In-Reply-To: <378215.rc1948104402@nixpkgs.nixlore.dev>
References: <378215@nixpkgs.nixlore.dev> <378215.rc1948104402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378215#discussion_r1948106798
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -26,13 +26,13 @@ let
> [...]
>      pname = "arm-trusted-firmware${lib.optionalString (platform != null) "-${platform}"}";
> -    version = "2.10.0";
> +    version = "2.12.0";
>  
>      src = fetchFromGitHub {
>        owner = "ARM-software";
>        repo = "arm-trusted-firmware";
>        rev = "v${version}";

Fixed in https://github.com/NixOS/nixpkgs/pull/378215/commits/2a133560fa1cc447d0f28f3fc053909e624b48e7.

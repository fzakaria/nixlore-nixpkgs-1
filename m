From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump armTrustedFirmware and use upstream source for the RK3588 platform
Date: Sun, 09 Feb 2025 13:18:59 +0000
Message-ID: <378215.rc1948104402@nixpkgs.nixlore.dev>
In-Reply-To: <378215.patch.6822ddcad621@nixpkgs.nixlore.dev>
References: <378215@nixpkgs.nixlore.dev> <378215.patch.6822ddcad621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378215#discussion_r1948104402
X-GitHub-Login: GaetanLepage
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

```suggestion
      tag = "v${version}";
```

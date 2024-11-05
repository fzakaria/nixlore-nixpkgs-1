From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayosd: 0-unstable-2024-04-15 -> 0.1.0
Date: Tue, 05 Nov 2024 04:04:35 +0000
Message-ID: <353591.rc1828695539@nixpkgs.nixlore.dev>
In-Reply-To: <353591.rc1828695189@nixpkgs.nixlore.dev>
References: <353591@nixpkgs.nixlore.dev> <353591.rc1828695189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353591#discussion_r1828695539
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayosd/package.nix b/pkgs/by-name/sw/swayosd/package.nix
> @@ -1,38 +1,38 @@
> [...]
> +  stdenv,
> +  udev,
>  }:
> -
>  stdenv.mkDerivation rec {
>    pname = "swayosd";
> -  version = "0-unstable-2024-04-15";
> +  version = "v0.1.0";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning

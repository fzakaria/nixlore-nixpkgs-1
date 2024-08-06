From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] [python-updates] Various updates, setuptools stabilization
Date: Tue, 06 Aug 2024 16:19:45 +0000
Message-ID: <332685.rc1705810828@nixpkgs.nixlore.dev>
In-Reply-To: <332685.rc1705410926@nixpkgs.nixlore.dev>
References: <332685@nixpkgs.nixlore.dev> <332685.rc1705410926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332685#discussion_r1705810828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -35,15 +35,15 @@
>  import ./generic.nix (
>    rec {
>      pname = "pillow";
> -    version = "10.3.0";
> +    version = "10.4.0";
>      format = "pyproject";

Feel free to untangle the pillow/pillow-simd mess yourself.

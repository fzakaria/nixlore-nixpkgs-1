From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxclocker: 1.4.0 -> 1.5.0
Date: Wed, 31 Jan 2024 01:06:53 +0000
Message-ID: <284535.rc1472186197@nixpkgs.nixlore.dev>
In-Reply-To: <284535.patch.284ed7b9144f@nixpkgs.nixlore.dev>
References: <284535@nixpkgs.nixlore.dev> <284535.patch.284ed7b9144f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284535#discussion_r1472186197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix b/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix
> @@ -22,13 +22,10 @@ stdenv.mkDerivation {
> [...]
> -  # provided by 'tuxclocker-plugins'
> -  patches = [ ./no-cpu-plugin.patch ];
> -
>    mesonFlags = [
>      "-Ddaemon=false"
>      "-Dgui=false"
>      "-Drequire-nvidia=true"
> +    "-Dplugins-cpu=false"

```suggestion
    "-Dplugins-cpu=false" # provided by tuxclocker-plugins
```

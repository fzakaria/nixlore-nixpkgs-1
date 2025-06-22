From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryzen-smu: 0.1.5-unstable-2024-01-03 -> 0.1.5-unstable-2025-06-04
Date: Sun, 22 Jun 2025 09:23:19 +0000
Message-ID: <418359.rc2160276742@nixpkgs.nixlore.dev>
In-Reply-To: <418359.patch.625754c6ffaa@nixpkgs.nixlore.dev>
References: <418359@nixpkgs.nixlore.dev> <418359.patch.625754c6ffaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418359#discussion_r2160276742
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -59,13 +59,14 @@ stdenv.mkDerivation {
>      runHook postInstall
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Linux kernel driver that exposes access to the SMU (System Management Unit) for certain AMD Ryzen Processors";
>      homepage = "https://gitlab.com/leogx9r/ryzen_smu";

Please also change homepage

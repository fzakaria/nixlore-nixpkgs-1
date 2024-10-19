From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Sat, 19 Oct 2024 02:41:19 +0000
Message-ID: <348417.rc1807165486@nixpkgs.nixlore.dev>
In-Reply-To: <348417.rc1804586849@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev> <348417.rc1804586849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#discussion_r1807165486
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -1,37 +1,45 @@
> [...]
> +  wrapQtAppsHook,
> +  python3,
> +}:
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "lenovo-legion-app";
> -  version = "0.0.12";
> +  version = "0.0.18";

> This should have been set but in postPatch we should only set 0.0.18

I have created a separate pr for this https://github.com/NixOS/nixpkgs/pull/349682

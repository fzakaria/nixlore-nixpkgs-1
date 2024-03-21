From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.catppuccin.catppuccin-vsc-icons: 0.12.0 -> 1.10.0
Date: Thu, 21 Mar 2024 19:02:15 +0000
Message-ID: <275798.rc1534495627@nixpkgs.nixlore.dev>
In-Reply-To: <275798.rc1534493621@nixpkgs.nixlore.dev>
References: <275798@nixpkgs.nixlore.dev> <275798.rc1534493621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275798#discussion_r1534495627
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -602,8 +602,8 @@ let
>            mktplcRef = {
>              name = "catppuccin-vsc-icons";
>              publisher = "catppuccin";
> -            version = "0.12.0";
> -            sha256 = "sha256-i47tY6DSVtV8Yf6AgZ6njqfhaUFGEpgbRcBF70l2Xe0=";
> +            version = "0.30.0";

Please, also add changelog. And description could just start with `A Visual Studio Code ...` to keep it consistent.

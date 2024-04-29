From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alacritty-theme: Fix `updateScript`, update
Date: Mon, 29 Apr 2024 05:54:35 +0000
Message-ID: <307504.rc1582569014@nixpkgs.nixlore.dev>
In-Reply-To: <307504.patch.26540cc2ac43@nixpkgs.nixlore.dev>
References: <307504@nixpkgs.nixlore.dev> <307504.patch.26540cc2ac43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307504#discussion_r1582569014
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/alacritty-theme/default.nix b/pkgs/data/themes/alacritty-theme/default.nix
> @@ -1,18 +1,18 @@
> [...]
>  , fetchFromGitHub
> -, nix-update-script
> +, unstableGitUpdater
>  , stdenvNoCC
>  , ... }:
>  
>  stdenvNoCC.mkDerivation (self: {
>    name = "alacritty-theme";

strictly speaking unrelated to this PR, but any reason that this uses `name` instead of `pname`?

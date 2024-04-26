From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-tweaks: unstable-2024-04-02 -> 0-unstable-2024-04-27
Date: Fri, 26 Apr 2024 00:30:11 +0000
Message-ID: <306865.rc1580288973@nixpkgs.nixlore.dev>
In-Reply-To: <306865.rc1580238522@nixpkgs.nixlore.dev>
References: <306865@nixpkgs.nixlore.dev> <306865.rc1580238522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306865#discussion_r1580288973
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc-tweaks/package.nix b/pkgs/by-name/la/labwc-tweaks/package.nix
> @@ -1,44 +1,42 @@
> [...]
>  , unstableGitUpdater
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation {
>    pname = "labwc-tweaks";
> -  version = "unstable-2024-04-02";
> +  version = "unstable-2024-04-25";

ah, ignore me then, I only post this suggestion to manually updated packages

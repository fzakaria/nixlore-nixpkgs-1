From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Remove top level `with lib;` and `with import ...` in `pkgs/top-level/`
Date: Tue, 12 Mar 2024 00:00:01 +0000
Message-ID: <293835.rc1520575927@nixpkgs.nixlore.dev>
In-Reply-To: <293835.rc1520432767@nixpkgs.nixlore.dev>
References: <293835@nixpkgs.nixlore.dev> <293835.rc1520432767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293835#discussion_r1520575927
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
> @@ -34,170 +23,186 @@ let self = rec {
>      in
>        unique (modules ++ concatLists (catAttrs "requiredKodiAddons" modules));
>  
> -  # package update scripts
> +  self = {

> 1. `kodi` comes from line 1 in both diffs.

Ah, I missed that. Seems alright then.

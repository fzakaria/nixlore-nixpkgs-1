From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.one-small-step-for-vimkind: init at 2024-11-07
Date: Thu, 07 Nov 2024 22:56:37 +0000
Message-ID: <354337.rc1833474500@nixpkgs.nixlore.dev>
In-Reply-To: <354337.patch.0b163fa12a3f@nixpkgs.nixlore.dev>
References: <354337@nixpkgs.nixlore.dev> <354337.patch.0b163fa12a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354337#discussion_r1833474500
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1,8 +1,11 @@
> [...]
> -final: prev:
>  {
> +  lib,
> +  buildVimPlugin,
> +  buildNeovimPlugin,
> +  fetchFromGitHub,
> +  fetchgit,
> +}: final: prev: {

Could you remove this change please ?

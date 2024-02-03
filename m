From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: fix clipboard issue
Date: Sat, 03 Feb 2024 11:33:29 +0000
Message-ID: <284202.rc1477051727@nixpkgs.nixlore.dev>
In-Reply-To: <284202.patch.c313242fe83e@nixpkgs.nixlore.dev>
References: <284202@nixpkgs.nixlore.dev> <284202.patch.c313242fe83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284202#discussion_r1477051727
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
> @@ -1,5 +1,21 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, callPackage
> +, wl-clipboard
> +, xclip
> +, makeWrapper
> +, withXclip ? true

@sund3RRR thank you for making the change

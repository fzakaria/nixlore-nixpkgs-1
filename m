From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-smash: init at 0.1.1
Date: Mon, 18 Nov 2024 18:39:34 +0000
Message-ID: <351949.rc1847080741@nixpkgs.nixlore.dev>
In-Reply-To: <351949.rc1819538059@nixpkgs.nixlore.dev>
References: <351949@nixpkgs.nixlore.dev> <351949.rc1819538059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351949#discussion_r1847080741
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-smash/package.nix b/pkgs/by-name/gi/git-smash/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  installShellFiles,
> +  makeWrapper,
> +  fuzzyMatcherPackage ? fzf,

Absolutely, added a comment.

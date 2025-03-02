From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.petsc4py: fix python installLibPath
Date: Sun, 02 Mar 2025 15:26:05 +0000
Message-ID: <385915.rc1976653579@nixpkgs.nixlore.dev>
In-Reply-To: <385915.rc1976653151@nixpkgs.nixlore.dev>
References: <385915@nixpkgs.nixlore.dev> <385915.rc1976653151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385915#discussion_r1976653579
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-ls/package.nix b/pkgs/by-name/gi/gitlab-ci-ls/package.nix
> @@ -10,16 +10,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "gitlab-ci-ls";
> -  version = "1.0.1";
> +  version = "1.0.2";

sorry for not cleanly rebase my code

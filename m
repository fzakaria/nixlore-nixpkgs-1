From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: init at 4.46.1
Date: Wed, 06 Mar 2024 13:08:57 +0000
Message-ID: <293719.rc1514458463@nixpkgs.nixlore.dev>
In-Reply-To: <293719.rc1514404658@nixpkgs.nixlore.dev>
References: <293719@nixpkgs.nixlore.dev> <293719.rc1514404658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293719#discussion_r1514458463
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
> @@ -0,0 +1,36 @@
> +{ buildNpmPackage, fetchFromGitHub, lib, nix-update-script }:

Thanks!
Fixed it.

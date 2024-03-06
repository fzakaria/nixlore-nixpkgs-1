From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: init at 4.46.1
Date: Wed, 06 Mar 2024 12:44:08 +0000
Message-ID: <293719.rc1514404658@nixpkgs.nixlore.dev>
In-Reply-To: <293719.patch.138daca430ba@nixpkgs.nixlore.dev>
References: <293719@nixpkgs.nixlore.dev> <293719.patch.138daca430ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293719#discussion_r1514404658
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
> @@ -0,0 +1,36 @@
> +{ buildNpmPackage, fetchFromGitHub, lib, nix-update-script }:

```suggestion
{ buildNpmPackage
, fetchFromGitHub
, lib
, nix-update-script
}:
```

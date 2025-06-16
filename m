From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samfirm-js: init at 0.3.0-unstable-2023-12-27
Date: Mon, 16 Jun 2025 11:57:55 +0000
Message-ID: <416737.rc2149799146@nixpkgs.nixlore.dev>
In-Reply-To: <416737.patch.e1d7968b15a0@nixpkgs.nixlore.dev>
References: <416737@nixpkgs.nixlore.dev> <416737.patch.e1d7968b15a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416737#discussion_r2149799146
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samfirm-js/package.nix b/pkgs/by-name/sa/samfirm-js/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "samfirm-js";
> +  version = "0.3.0+git5e2537c";

Forgot to mention: for commits outside of tags the convention is to use `VERSION-unstable-YYYY-MM-DD`, where version is a tag or, if no tags or versioning whatsoever, 0
```suggestion
  version = "0.3.0-unstable-2023-12-27";
```

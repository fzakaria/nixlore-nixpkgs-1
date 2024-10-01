From: "kczulko" <kczulko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsts: init 5.0.3
Date: Tue, 01 Oct 2024 12:34:19 +0000
Message-ID: <344604.rc1782689513@nixpkgs.nixlore.dev>
In-Reply-To: <344604.patch.5a5026b98893@nixpkgs.nixlore.dev>
References: <344604@nixpkgs.nixlore.dev> <344604.patch.5a5026b98893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344604#discussion_r1782689513
X-GitHub-Login: kczulko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsts/package.nix b/pkgs/by-name/gs/gsts/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "gsts";
> +  version = "5.0.3";

You may want to try 5.0.4 there.

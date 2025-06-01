From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix version in about page
Date: Sun, 01 Jun 2025 09:09:22 +0000
Message-ID: <411803.rc2118919709@nixpkgs.nixlore.dev>
In-Reply-To: <411803.rc2118916147@nixpkgs.nixlore.dev>
References: <411803@nixpkgs.nixlore.dev> <411803.rc2118916147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411803#discussion_r2118919709
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -36,6 +38,8 @@ buildNpmPackage rec {
>    nativeBuildInputs =
>      [
>        pkg-config
> +      jq
> +      moreutils

`moreutils` provides the `sponge` binary that is used to do replacements with `jq` "in place"

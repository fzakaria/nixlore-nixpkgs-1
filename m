From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jreleaser-cli: init at 1.13.1
Date: Tue, 06 Aug 2024 11:15:49 +0000
Message-ID: <301914.rc1705358418@nixpkgs.nixlore.dev>
In-Reply-To: <301914.patch.b450e893b883@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev> <301914.patch.b450e893b883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914#discussion_r1705358418
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jr/jreleaser-cli/package.nix b/pkgs/by-name/jr/jreleaser-cli/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchurl, makeWrapper, jre }:
> +stdenv.mkDerivation rec {
> +  pname = "jreleaser-cli";
> +  version = "1.11.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/jreleaser/jreleaser/releases/download/v${version}/jreleaser-tool-provider-${version}.jar";
> +    sha256 = "sha256-VkINXKVBBBK6/PIRPMVKZGY9afE7mAsqrcFPh2Algqk=";

```suggestion
    hash = "sha256-VkINXKVBBBK6/PIRPMVKZGY9afE7mAsqrcFPh2Algqk=";
```

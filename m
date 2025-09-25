From: "cococolanosugar" <cococolanosugar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goframe-gf: init at 2.9.3
Date: Thu, 25 Sep 2025 12:08:56 +0000
Message-ID: <402425.rc2378870672@nixpkgs.nixlore.dev>
In-Reply-To: <402425.rc2377602246@nixpkgs.nixlore.dev>
References: <402425@nixpkgs.nixlore.dev> <402425.rc2377602246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402425#discussion_r2378870672
X-GitHub-Login: cococolanosugar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goframe-cli/package.nix b/pkgs/by-name/go/goframe-cli/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "gf";

This CLI tool is originally named gf, but since there is already a package named gf in nixpkgs, I have renamed the package to goframe-gf while keeping the binary name as gf.

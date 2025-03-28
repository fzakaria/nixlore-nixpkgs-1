From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergogen: init at 4.1.0
Date: Fri, 28 Mar 2025 00:13:24 +0000
Message-ID: <393730.rc2017744616@nixpkgs.nixlore.dev>
In-Reply-To: <393730.patch.4f5e15251434@nixpkgs.nixlore.dev>
References: <393730@nixpkgs.nixlore.dev> <393730.patch.4f5e15251434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393730#discussion_r2017744616
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergogen/package.nix b/pkgs/by-name/er/ergogen/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  ...
> +}:
> +
> +buildNpmPackage rec {

```suggestion
buildNpmPackage (finalAttrs: {
```

From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-json-languageserver: migrate from nodePackages
Date: Thu, 26 Jun 2025 00:53:21 +0000
Message-ID: <418336.rc2167876924@nixpkgs.nixlore.dev>
In-Reply-To: <418336.rc2167610377@nixpkgs.nixlore.dev>
References: <418336@nixpkgs.nixlore.dev> <418336.rc2167610377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418336#discussion_r2167876924
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  typescript,
> +}:
> +
> +buildNpmPackage rec {

fixed.
Thank you for your obvious and details explanation of the `finalAttrs`.
I understand the problem of `rec` and why we should use the `finalAttrs` pattern.

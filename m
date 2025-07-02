From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-css-languageserver: init at 1.101.2
Date: Wed, 02 Jul 2025 00:02:52 +0000
Message-ID: <420715.rc2178745711@nixpkgs.nixlore.dev>
In-Reply-To: <420715.rc2178601105@nixpkgs.nixlore.dev>
References: <420715@nixpkgs.nixlore.dev> <420715.rc2178601105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420715#discussion_r2178745711
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  makeWrapper,

Replaced makeWrapper with makeBinaryWrapper, thank you!

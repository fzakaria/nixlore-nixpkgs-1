From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-css-languageserver: init at 1.101.2
Date: Tue, 01 Jul 2025 21:52:08 +0000
Message-ID: <420715.rc2178601105@nixpkgs.nixlore.dev>
In-Reply-To: <420715.patch.f8b642b431d6@nixpkgs.nixlore.dev>
References: <420715@nixpkgs.nixlore.dev> <420715.patch.f8b642b431d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420715#discussion_r2178601105
X-GitHub-Login: drupol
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

makeBinaryWrapper

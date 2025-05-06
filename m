From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-connect-openapi: init at 0.22.1
Date: Tue, 06 May 2025 16:25:38 +0000
Message-ID: <398495.rc2075845735@nixpkgs.nixlore.dev>
In-Reply-To: <398495.patch.bb6653f594a2@nixpkgs.nixlore.dev>
References: <398495@nixpkgs.nixlore.dev> <398495.patch.bb6653f594a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398495#discussion_r2075845735
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-connect-openapi/package.nix b/pkgs/by-name/pr/protoc-gen-connect-openapi/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

consider using finalAttrs. Not required but most reviewers nowadays like it.

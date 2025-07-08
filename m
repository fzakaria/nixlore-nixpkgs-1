From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Tue, 08 Jul 2025 08:32:14 +0000
Message-ID: <422796.rc2191844242@nixpkgs.nixlore.dev>
In-Reply-To: <422796.rc2191732603@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.rc2191732603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2191844242
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leanexplore/package.nix b/pkgs/by-name/le/leanexplore/package.nix
> @@ -0,0 +1,72 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +  callPackage,
> +  makeWrapper,

This is faster, and this is the recommended way, check the manual, it is written in there.

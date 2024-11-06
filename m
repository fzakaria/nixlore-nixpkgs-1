From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Wed, 06 Nov 2024 18:40:21 +0000
Message-ID: <347776.rc1831538229@nixpkgs.nixlore.dev>
In-Reply-To: <347776.rc1811579036@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev> <347776.rc1811579036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1831538229
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -0,0 +1,57 @@
> +{
> +  runCommand,
> +  buildEnv,
> +  makeWrapper,
> +  lib,
> +}:
> +rec {

Couldn't this be a recursive variable in a `let`?

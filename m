From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Thu, 14 Nov 2024 19:46:04 +0000
Message-ID: <347776.rc1842803564@nixpkgs.nixlore.dev>
In-Reply-To: <347776.patch.d3c8c86ac4b5@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev> <347776.patch.d3c8c86ac4b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1842803564
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -0,0 +1,99 @@
> +{
> +  runCommand,
> +  buildEnv,
> +  makeWrapper,
> +  lib,
> +  python311,

Does it have to be specifically 3.11, or could this be just `python3`?

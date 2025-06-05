From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove rec when using finalAttrs
Date: Thu, 05 Jun 2025 14:21:02 +0000
Message-ID: <414239.rc2128982379@nixpkgs.nixlore.dev>
In-Reply-To: <414239.patch.b8ade8b3a307@nixpkgs.nixlore.dev>
References: <414239@nixpkgs.nixlore.dev> <414239.patch.b8ade8b3a307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414239#discussion_r2128982379
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/besu/package.nix b/pkgs/by-name/be/besu/package.nix
> @@ -9,9 +9,12 @@
>    testers,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: rec {
> +let
>    pname = "besu";
>    version = "24.1.2";

Why not just inline these?

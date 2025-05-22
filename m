From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-conduit: 0.9.0 -> 0.10.3
Date: Thu, 22 May 2025 17:40:20 +0000
Message-ID: <409425.rc2103092640@nixpkgs.nixlore.dev>
In-Reply-To: <409425.patch.f94efea47855@nixpkgs.nixlore.dev>
References: <409425@nixpkgs.nixlore.dev> <409425.patch.f94efea47855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409425#discussion_r2103092640
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-conduit/package.nix b/pkgs/by-name/ma/matrix-conduit/package.nix
> @@ -10,23 +10,23 @@
> [...]
> +  version = "0.10.3";
>  
>    src = fetchFromGitLab {
>      owner = "famedly";
>      repo = "conduit";
> -    rev = "v${version}";
> -    hash = "sha256-mQLfRAun2G/LDnw3jyFGJbOqpxh2PL8IGzFELRfAgAI=";
> +    rev = "v${finalAttrs.version}";

optional: tag ?

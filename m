From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Sun, 29 Jun 2025 14:50:57 +0000
Message-ID: <420974.rc2173785542@nixpkgs.nixlore.dev>
In-Reply-To: <420974.rc2173783196@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev> <420974.rc2173783196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#discussion_r2173785542
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -95,16 +96,36 @@ let
> [...]
> +    tarball = import ./make-tarball.nix {
> +      inherit
> +        pkgs
> +        lib-tests
> +        nixpkgs
> +        officialRelease
> +        ;
> +    };

It's now a separate commit.

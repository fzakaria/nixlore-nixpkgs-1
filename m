From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 00:45:38 +0000
Message-ID: <333948.rc1724140656@nixpkgs.nixlore.dev>
In-Reply-To: <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1724140656
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -664,7 +664,7 @@ stdenv.mkDerivation (finalAttrs: {
>        # Development headers in $dev/include.
>        mit
>      ];
> -    maintainers = [ lib.maintainers.sigmasquadron ];
> +    maintainers = with lib.maintainers; [ sigmasquadron ];

FWIW, that comment was strictly about the semiotics of the *empty* maintainer list. I don’t think anyone objects to the form you have here, if it’s your preference. (Key phrase *your preference* though; this is not a blocking comment.)

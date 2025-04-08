From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: 0-unstable-2024-11-18 -> 0.12-unstable-2025-03-08
Date: Tue, 08 Apr 2025 20:15:15 +0000
Message-ID: <396950.rc2033954194@nixpkgs.nixlore.dev>
In-Reply-To: <396950.rc2033952596@nixpkgs.nixlore.dev>
References: <396950@nixpkgs.nixlore.dev> <396950.rc2033952596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396950#discussion_r2033954194
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -118,7 +119,7 @@ buildNpmPackage rec {
>          rcoeurjoly
>          amerino
>        ]
> -      ++ [ lib.teams.ngi ];
> +      ++ lib.teams.ngi.members;

Although, to be able to better test the other changes, it would be best to split the fix for the maintainers into a separate PR which **only** does that, so that we can merge this ahead of time.

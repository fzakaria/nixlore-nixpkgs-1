From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: 0-unstable-2024-11-18 -> 0.12-unstable-2025-03-08
Date: Thu, 10 Apr 2025 09:23:50 +0000
Message-ID: <396950.rc2036909522@nixpkgs.nixlore.dev>
In-Reply-To: <396950.rc2033952596@nixpkgs.nixlore.dev>
References: <396950@nixpkgs.nixlore.dev> <396950.rc2033952596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396950#discussion_r2036909522
X-GitHub-Login: eljamm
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

Ah, I see, thanks!

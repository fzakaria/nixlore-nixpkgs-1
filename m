From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lomiri.lomiri-schemas: 0.1.5 -> 0.1.6
Date: Mon, 06 Jan 2025 02:23:36 +0000
Message-ID: <370966.rc1903493243@nixpkgs.nixlore.dev>
In-Reply-To: <370966.patch.cc3a613c5a01@nixpkgs.nixlore.dev>
References: <370966@nixpkgs.nixlore.dev> <370966.patch.cc3a613c5a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370966#discussion_r1903493243
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix b/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
> @@ -58,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-11pEhFi39Cvqb9Hg47kT8+5hq+bz6WmySqaIdwt1MVk=";
>      })
>  
> +    # Remove when https://gitlab.com/ubports/development/core/lomiri-app-launch/-/merge_requests/65 merged & in release

Please download and vendor the patch.

There is rising concerns about the availability of the URL, if the patch is in nixpkgs directly this is not a problem.

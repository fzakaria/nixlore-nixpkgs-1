From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lomiri.lomiri-schemas: 0.1.5 -> 0.1.6
Date: Sun, 12 Jan 2025 00:24:50 +0000
Message-ID: <370966.rc1912327108@nixpkgs.nixlore.dev>
In-Reply-To: <370966.rc1903493243@nixpkgs.nixlore.dev>
References: <370966@nixpkgs.nixlore.dev> <370966.rc1903493243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370966#discussion_r1912327108
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix b/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
> @@ -58,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-11pEhFi39Cvqb9Hg47kT8+5hq+bz6WmySqaIdwt1MVk=";
>      })
>  
> +    # Remove when https://gitlab.com/ubports/development/core/lomiri-app-launch/-/merge_requests/65 merged & in release

There's a section in our contributing document specifically for this: https://github.com/NixOS/nixpkgs/blob/2c8f8a719a9018a43984062272ebf5772dc786d6/pkgs/README.md#vendoring-patches

> In the following cases, a `.patch` file _should_ be added to Nixpkgs repository, instead of retrieved:
> 
> […]
> 
> - is already proposed upstream but not merged yet

Just linking that would've been enough to clear that up for me.

---

Since then, both MRs have been accepted & merged, so this is all not relevant for this PR anymore.

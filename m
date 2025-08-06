From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 20:33:47 +0000
Message-ID: <419337.rc2258233929@nixpkgs.nixlore.dev>
In-Reply-To: <419337.rc2233894787@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.rc2233894787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2258233929
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -1,10 +1,93 @@
> [...]
> +  fetchgit,
> +  cctools,
> +  ninja,
> +  python3,
> 
> -callPackage ./generic.nix args {
>    # Note: Please use the recommended version for Chromium stable, i.e. from
>    # <nixpkgs>/pkgs/applications/networking/browsers/chromium/info.json

I suspect this comes down to the same rationale as with `v8` (which is no longer in nixpkgs).

"There are no releases, so stable is whatever Chromium uses in its stable releases"

Will have to double-check. Maybe in a different PR at a different time?

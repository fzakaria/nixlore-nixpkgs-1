From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 18:30:01 +0000
Message-ID: <419337.rc2257961811@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2257961811
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>    hardeningDisable = [ "format" ];
>  
>    configurePhase = ''
> +    runHook preConfigure

Nit: Leaving a newline between `runHook` and the rest of the phase to leave some room to breathe is a thing across all of our docs and also the much more common pattern in nixpkgs. But it is not something that is actively being enforced by tooling. I would appreciate it if you could add those, but I won't block this PR because of this.

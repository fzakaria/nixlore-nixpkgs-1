From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 15:21:43 +0000
Message-ID: <400351.c2888455936@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888455936
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And we don't disable variants by default yet until:
> 
> 1. All variants are out of stage.nix
> 
> 2. We can truly get nixpkgs to eval and work without calling to variants when it's disabled

Yeah, but we can do the same with aliases. We don't need to turn all of them into aliases at once. We can do that once they would pass CI, because they are not referenced anymore.

From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for jsaddle libs
Date: Mon, 29 Apr 2024 22:47:14 +0000
Message-ID: <307853.c2083815736@nixpkgs.nixlore.dev>
In-Reply-To: <307853@nixpkgs.nixlore.dev>
References: <307853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307853#issuecomment-2083815736
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This entry also looks outdated
> > https://github.com/NixOS/nixpkgs/blob/a99ef0a8ddc10b8ad9a0da32cf1fad7d19b08a1b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml#L845
> 
> Is it? jsaddle-webkitgtk2 works. But did the jsaddle-webkitgtk library ever get migrated to a not-deprecated dependency?
> 
> If you can get it to build when you remove it from that block list: Sure, let’s go ahead.

I be blind, hadn't noticed this one doesn't have the `2`

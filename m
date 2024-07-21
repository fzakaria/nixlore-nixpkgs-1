From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngrok: 3.7.0 -> 3.10.1
Date: Sun, 21 Jul 2024 12:30:09 +0000
Message-ID: <319368.c2241594124@nixpkgs.nixlore.dev>
In-Reply-To: <319368@nixpkgs.nixlore.dev>
References: <319368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319368#issuecomment-2241594124
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bobvanderlinden I'll merge this since this package seems broken.
> 
> But could you please take this opportunity and fix the package issues? Such as
> 
> * phases hooks are missing: unpackPhase, buildPhase, installPhase
> * platforms: lib.platforms.unix;
> * move package to `pkgs/by-name`.
> * nixfmt
> * add meta.downloadPage # Where is it downloaded from?
> * add meta.changelog # Is there a changelog?
> * remove nested with (`with lib;`) from meta

Thanks for the suggestions! I've included them in https://github.com/NixOS/nixpkgs/pull/328897

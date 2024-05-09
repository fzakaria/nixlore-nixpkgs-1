From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: home-assistant (sigstore-rekor-types)
Date: Thu, 09 May 2024 03:27:20 +0000
Message-ID: <310122.c2101865660@nixpkgs.nixlore.dev>
In-Reply-To: <310122@nixpkgs.nixlore.dev>
References: <310122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310122#issuecomment-2101865660
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't really get maintainer attention unless they are tagged:
```
$ nix eval --impure --expr 'with import <nixpkgs> {}; map (builtins.getAttr "github") home-assistant.meta.maintainers' 
[ "fabaff" "mweinelt" "Mic92" ]
```
@fabaff @mweinelt @Mic92

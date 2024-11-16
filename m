From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: 5.8.3 -> 6.0.0
Date: Sat, 16 Nov 2024 00:23:57 +0000
Message-ID: <355512.c2480202031@nixpkgs.nixlore.dev>
In-Reply-To: <355512@nixpkgs.nixlore.dev>
References: <355512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355512#issuecomment-2480202031
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your work on this.
> 
> Based on the name, I would have expected `fetchSubmodules` to be necessary and the fix. This problem must have been solved in other Nix packages, submodules aren't that uncommon.
> 
> Lmk if there's more I can do to help.

Unfortunately, still getting the same error with that build. I tried this snippet (unsure of a way to point to this via `fetchFromGithub`): 
```nix
  src = fetchTarball {
    url = "https://github.com/olets/zsh-abbr/releases/download/v6.0.0/v6.0.0.tar.gz";
    sha256 = "sha256:1lqi39cx2zsgym7lhk9cbxf3b9brykhd9hxni99338kmwpv6j5vs";
  };
```
With no luck.

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: crash at start up
Date: Sat, 29 Jun 2024 07:13:57 +0000
Message-ID: <318770.c2198023000@nixpkgs.nixlore.dev>
In-Reply-To: <318770@nixpkgs.nixlore.dev>
References: <318770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318770#issuecomment-2198023000
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is how I'd get the list of maintainers:
```
$ nix eval --impure --expr 'with import <nixpkgs> {}; map (builtins.getAttr "github") kdePackages.kdenlive.meta.maintainers'
[ "ilya-fedin" "K900" "LunNova" "mjm" "NickCao" "SuperSandro2000" "ttuegel" ]
```

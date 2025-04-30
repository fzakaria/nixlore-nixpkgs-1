From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts: M+ font package containing invalid character
Date: Wed, 30 Apr 2025 01:31:13 +0000
Message-ID: <402922.c2840589384@nixpkgs.nixlore.dev>
In-Reply-To: <402922@nixpkgs.nixlore.dev>
References: <402922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402922#issuecomment-2840589384
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was about to open an issue for this too. I tried wrapping the package name with "" but it did not work at all... so I guess I will swap to manual .ttf installation until the package name gets fixed.

Are you sure? I added this line to a local registry:
```nix
"m+" = pkgs.nerd-fonts."m+";
```
and ran
```fish
nix build .#m+ --no-link --print-out-paths
```
It just did well.

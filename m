From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: inshellisense
Date: Wed, 15 Jan 2025 14:22:23 +0000
Message-ID: <373999.c2592991949@nixpkgs.nixlore.dev>
In-Reply-To: <373999@nixpkgs.nixlore.dev>
References: <373999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373999#issuecomment-2592991949
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kashw2 it's probably a problem on my side then.
I see that the 24.11 package should have version [0.0.1-rc.18](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=inshellisense), and unstable should be 0.0.1-rc.20.

But my nixos-rebuild got 0.0.1-rc.16 installed with 24.11, so maybe my unstable channel is also outdated 🤔 
Only got started with nix/nixos a couple weeks ago, still learning the ropes.

```nushell
$ nix-store -qR /run/current-system | grep -E '/nix/store' | grep inshellisense
/nix/store/nzvhh8i9zk79imf7w4mn48gxybi7vimr-inshellisense-0.0.1-rc.16
```

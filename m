From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] signal-desktop: move to pkgs/by-name; signal-desktop{x86_64-linux, aarch64-linux, darwin}: 7.33.0 -> 7.34.0; add myself to maintainers
Date: Fri, 22 Nov 2024 17:15:28 +0000
Message-ID: <358187.c2494325211@nixpkgs.nixlore.dev>
In-Reply-To: <358187@nixpkgs.nixlore.dev>
References: <358187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358187#issuecomment-2494325211
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're good to just delete that line from `all-packages.nix`.

EDIT: if that somehow doesn't work, try the suggestion from the check:
```
signal-desktop = callPackage ./../by-name/si/signal-desktop/package.nix { };
```

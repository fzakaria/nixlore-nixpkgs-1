From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] signal-desktop: move to pkgs/by-name; signal-desktop{x86_64-linux, aarch64-linux, darwin}: 7.33.0 -> 7.34.0; add myself to maintainers
Date: Fri, 22 Nov 2024 16:54:03 +0000
Message-ID: <358187.r2455063823@nixpkgs.nixlore.dev>
In-Reply-To: <358187@nixpkgs.nixlore.dev>
References: <358187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358187#pullrequestreview-2455063823
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update the darwin package to version 7.34, too. One can get the hash with:

```
nix hash to-sri --type sha256 $(nix-prefetch-url https://updates.signal.org/desktop/signal-desktop-mac-universal-7.34.0.dmg)
```

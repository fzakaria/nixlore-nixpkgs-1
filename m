From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-artwork.wallpapers.*: Update
Date: Tue, 08 Apr 2025 12:15:26 +0000
Message-ID: <396390.c2786242172@nixpkgs.nixlore.dev>
In-Reply-To: <396390@nixpkgs.nixlore.dev>
References: <396390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396390#issuecomment-2786242172
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefix the commit titles with `nixos-artwork.wallpapers.` please, so CI can actually test them.

```
Cannot nix-instantiate `nineish-catppuccin-mocha.passthru.tests` because:
error: attribute 'nineish-catppuccin-mocha' in selection path 'nineish-catppuccin-mocha.passthru.tests' not found
```

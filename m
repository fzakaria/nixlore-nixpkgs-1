From: "ngn999" <ngn999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: texliveFull
Date: Mon, 30 Jun 2025 00:10:46 +0000
Message-ID: <421014.c3017308456@nixpkgs.nixlore.dev>
In-Reply-To: <421014@nixpkgs.nixlore.dev>
References: <421014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421014#issuecomment-3017308456
X-GitHub-Login: ngn999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's `texlivePackages.luatex`:
```bash
nix-shell -p texlivePackages.luatex
```

I think it is introduced in #413558 .
@chrjabs 

A similar issue is [here](https://github.com/NixOS/nixpkgs/issues/388423#issuecomment-2708847334).

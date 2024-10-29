From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: Fix missing runtime py dep.
Date: Tue, 29 Oct 2024 12:57:40 +0000
Message-ID: <352029.c2444143656@nixpkgs.nixlore.dev>
In-Reply-To: <352029@nixpkgs.nixlore.dev>
References: <352029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352029#issuecomment-2444143656
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
Did you get the `ModuleNotFoundError: No module named 'psutil'` error when you installed it?

For testing the packages I usually run this:
```nix
nix-shell -E 'with import <nixpkgs> {}; callPackage ./pkgs/by-name/wp/wprs/package.nix {}'
```
I didn't get the error in shell but running the bin file directly gives the error.

your patch fixes that 👍

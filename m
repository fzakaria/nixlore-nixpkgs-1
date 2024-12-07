From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: `nix-shell doc` doesn't work (only `nix develop .#nixpkgs-manual.shell` works) and the `redirects` complains `doc/build-helpers/fixed-point-arguments.chapter.md`
Date: Sat, 07 Dec 2024 21:40:05 +0000
Message-ID: <362850.c2525318667@nixpkgs.nixlore.dev>
In-Reply-To: <362850@nixpkgs.nixlore.dev>
References: <362850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362850#issuecomment-2525318667
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this same error trying to work from the main `nixpkgs` directory. Moving to the `nixpkgs/doc` directory and running `nix-shell` worked as expected.

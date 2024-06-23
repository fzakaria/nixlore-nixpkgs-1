From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revolt-desktop: darwin support
Date: Sun, 23 Jun 2024 11:25:47 +0000
Message-ID: <320128.c2184950741@nixpkgs.nixlore.dev>
In-Reply-To: <320128@nixpkgs.nixlore.dev>
References: <320128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320128#issuecomment-2184950741
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to use overrideAttrs here? Can we not do it like [warp-terminal](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/wa/warp-terminal/package.nix)? (maybe not the best example)

This is in contrary with @drupol's request; to be honest, I'm in favor of not duplicating things

> If you have time please move this to `by-name` as well!

Will do

From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 16:16:51 +0000
Message-ID: <415640.c2963438651@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2963438651
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One note (nonblocking): might be nice if we got some form of `package` option. I haven't been able to use the module, since I want to build `nixos-rebuild-ng` with `lix`, so I've just been [adding my own overridden package](https://github.com/llakala/nixos/blob/931237ac5d55a651964b5ce24c262cd43b4b3844/config/features/nixos-rebuild-ng.nix#L8) to `environment.systemPackages` and it takes precedence. Obviously, this isn't ideal.

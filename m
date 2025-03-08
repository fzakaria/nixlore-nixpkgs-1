From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs-flake: pass full flake to registry if possible
Date: Sat, 08 Mar 2025 02:21:58 +0000
Message-ID: <388090.c2707905139@nixpkgs.nixlore.dev>
In-Reply-To: <388090@nixpkgs.nixlore.dev>
References: <388090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388090#issuecomment-2707905139
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you're able, maybe you can put just a narHash on the path input to avoid throwing too much flake internals into the NixOS derivation hash?

[That's what the `flake` option does](https://github.com/NixOS/nixpkgs/blob/22d1592a3d52119452cb1f1b632907d4d317fc91/nixos/modules/config/nix-flakes.nix#L83-L91) if I'm understanding correctly (+ a couple other attributes)

Or should this be done in the `nixpkgs.flake.source` definition?

> Is there a bug in NixOS/nix for this behaviour?

I wasn't sure of it at the time of my forum post, but I'd say https://github.com/NixOS/nix/issues/11228 represents it the most

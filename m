From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nix-gc: No validation for nix.gc.options leads to silent runtime failures
Date: Fri, 04 Jul 2025 22:27:52 +0000
Message-ID: <422538.c3037325343@nixpkgs.nixlore.dev>
In-Reply-To: <422538@nixpkgs.nixlore.dev>
References: <422538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422538#issuecomment-3037325343
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, these config flags can only be checked by having some dry-run command in the application, not at eval time.

There's also different implementations, you'd need to coordinate with Nix and Lix to implement said check command. I'm not sure how actionable this is in nixpkgs, tbh.

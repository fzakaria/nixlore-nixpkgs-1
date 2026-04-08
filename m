From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Wed, 08 Apr 2026 16:52:46 +0000
Message-ID: <369694.c4207955182@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-4207955182
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Well, I’m not totally confident if the behaviour is underdefined at this point or if it’s been fully worked out. But the weird behaviour mostly arises when you deal with chroot stores and especially mixing chroot stores with non‐chroot stores, which are relevant for NixOS installer stuff but otherwise reasonably obscure territory for users.

(Honestly most stuff relies on underspecified Nix behaviour though…)

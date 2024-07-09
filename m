From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Tue, 09 Jul 2024 17:46:19 +0000
Message-ID: <325674.c2218310545@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2218310545
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but _why_?

Dealing with state is a liability. `stateVersion` makes users deal with more state. So `stateVersion` is a liability for users, and it's not even necessary.
I'll add that. EDIT: not sure; it's already huge, and talking about liabilities is not all that relevant to the problem at hand.

> More generally, I'm having trouble following the logic in making NixOS module maintainers make compatibility decisions about the macos-builder appliance.

It's not actually all that macOS-specific, and it could easily be ported to, say, NixBSD, or even to NixOS itself, as a more robust/pure alternative to binfmt qemu-user emulation.

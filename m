From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Tue, 17 Sep 2024 09:36:35 +0000
Message-ID: <325674.c2355053296@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2355053296
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all NixOS module maintainers

Only the core modules, Nix modules, SSH.

> if there were similar appliances for NixBSD, NixOS, etc. then we'd have to update _all of them_ whenever dealing with a breaking change.

This could probably be handled with a single "profile" module that's portable.

> we could force all users to deal with all breaking changes immediately.

That's not what I'm arguing for.

I'm only proposing that the maintainers of a small set of modules make a decision for a stateless appliance VM, and I can help with that.

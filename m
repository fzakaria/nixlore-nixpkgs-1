From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a Nixpkgs system for non-NixOS Linux and NetBSD
Date: Tue, 23 Apr 2024 18:26:02 +0000
Message-ID: <306038.c2073102003@nixpkgs.nixlore.dev>
In-Reply-To: <306038@nixpkgs.nixlore.dev>
References: <306038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306038#issuecomment-2073102003
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That still requires Nix to be installed

Not needed. Even NixOS runs well without Nix being installed (in system closure).

> and the Nix store to exist.

That's what `nix bundle` deals with. You can find some interesting bundles, such as [appimage bundle](https://github.com/ralismark/nix-appimage). Currently nixpkgs does not have in-tree support for these.

We had some functions to create working snap packages, but sadly nobody maintained it, so it was removed in https://github.com/NixOS/nixpkgs/pull/293416.

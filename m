From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Sun, 24 Dec 2023 06:18:22 +0000
Message-ID: <270266.c1868442815@nixpkgs.nixlore.dev>
In-Reply-To: <270266@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#issuecomment-1868442815
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped into this a few minutes ago. I've taken the opportunity to use the `gnome3` flavor, and it works like a charm.
Also, I noticed that `pinentry-gtk2` is also handled by NixOS' `programs.gnupg.agent.pinentryFlavor`, as you can see [here](https://github.com/NixOS/nixpkgs/blob/cb574470bb7e360016c254867f7734a95812b47f/nixos/modules/programs/gnupg.nix#L20-L21) and [here](https://github.com/NixOS/nixpkgs/blob/cb574470bb7e360016c254867f7734a95812b47f/nixos/modules/programs/gnupg.nix#L77-L78).

I think those bits should perhaps be revised as well.

Thanks for the spring cleaning!

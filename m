From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: seg faults when going into settings
Date: Thu, 08 May 2025 18:54:20 +0000
Message-ID: <405320.c2863990741@nixpkgs.nixlore.dev>
In-Reply-To: <405320@nixpkgs.nixlore.dev>
References: <405320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405320#issuecomment-2863990741
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `qtwayland` should provide a QPA platform. What is the output of `nix derivation show github:nixos/nixpkgs/nixos-unstable#telegram-desktop.unwrapped | grep qtwayland`?

Currently building an update to `telegram-desktop`, so that might also do it.

Edit: forgot to mention it, but I cannot reproduce this.

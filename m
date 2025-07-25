From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.jdk
Date: Fri, 25 Jul 2025 11:44:32 +0000
Message-ID: <425328.c3117485594@nixpkgs.nixlore.dev>
In-Reply-To: <425328@nixpkgs.nixlore.dev>
References: <425328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425328#issuecomment-3117485594
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the pointer and sorry for my ignorance but what is the difference between `nixpkgs-unstable` and `nixos-unstable` ?

Those channels are both "unstable" channels taken from the master branch. However they each have a different set of things that need to "pass" before they are updated. See https://wiki.nixos.org/wiki/Channel_branches#Internal_channel_update_process

`nixos-unstable` is generally intended for building NixOS systems, while `nixpkgs-unstable` is generally intended for other usages.

E.g. `nixpkgs-unstable` is a good fit for things like nix-darwin, non-nixos home-manager, individual flakes that define one or two standalone packages, etc.

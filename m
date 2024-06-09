From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior: 2.6.2 -> 3.0.2
Date: Sun, 09 Jun 2024 04:15:24 +0000
Message-ID: <318388.c2156308337@nixpkgs.nixlore.dev>
In-Reply-To: <318388@nixpkgs.nixlore.dev>
References: <318388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318388#issuecomment-2156308337
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes so because this is such a breaking change, this version 3.0 was introduced in Nixpkgs in a separate package - [`taskwarrior3`](https://search.nixos.org/packages?channel=unstable&from=0&size=15&sort=relevance&type=packages&query=taskwarrior3). See [the expression for it](https://github.com/NixOS/nixpkgs/blob/051f920625ab5aabe37c920346e3e69d7d34400e/pkgs/by-name/ta/taskwarrior3/package.nix) to learn how you should have packaged this (no need to run `cmake` commands manually...).

I personally didn't know that `taskwarrior` had a 3.0 release and that it is available in Nixpkgs, so thanks for notifying me :).

From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 51.17 -> 51.21
Date: Sun, 18 May 2025 22:16:27 +0000
Message-ID: <403938.c2889240578@nixpkgs.nixlore.dev>
In-Reply-To: <403938@nixpkgs.nixlore.dev>
References: <403938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403938#issuecomment-2889240578
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to run existing battle.net bottle, I've also tried to create it from scratch, same issue. Runners look good. Bottles are launched from nix-shell, I' haven't configured anything special, this is on NixOS machine with basic hyprland setup, 51.17 worked fine.

A bit off-topic, but I also run Battle.net, which recently [broke](https://www.reddit.com/r/Lutris/comments/1kbx0lq/battlenet_update_agent_strikes_again/) (still ran, just unusable). It still started fine after the update and now I could also download `ge-proton10-1` and it works again. (This is why I created the PR :P)

From: "GraithTiger" <GraithTiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf
Date: Thu, 22 Aug 2024 08:13:15 +0000
Message-ID: <336490.c2304053039@nixpkgs.nixlore.dev>
In-Reply-To: <336490@nixpkgs.nixlore.dev>
References: <336490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336490#issuecomment-2304053039
X-GitHub-Login: GraithTiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here with home-manager on SteamOS.

I noticed that in https://github.com/NixOS/nixpkgs/issues/300107#issuecomment-2278374894 it was mentioned that the librewolf nix isn't pulling from the upstream source, but is simply patching firefox. Might this be related?

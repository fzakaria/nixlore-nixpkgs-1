From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Thu, 20 Mar 2025 08:08:18 +0000
Message-ID: <391262.c2739518051@nixpkgs.nixlore.dev>
In-Reply-To: <391262@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#issuecomment-2739518051
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so apparently Samba mirrors changed their URL scheme again between me making that change and rebasing it on top of master, so that's fixed now.

Also, I checked most of the touched packages by `nix-build`ing their `.src`s with `hashed-mirrors = ` in my `nix.conf` (I checked all where I edited the hash, a bunch of Samba ones, and some random Savannah ones), and everything works.

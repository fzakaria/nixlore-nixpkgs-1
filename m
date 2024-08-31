From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] Backport fix for ceph with dmcrypt
Date: Sat, 31 Aug 2024 19:11:20 +0000
Message-ID: <338630.c2323019981@nixpkgs.nixlore.dev>
In-Reply-To: <338630@nixpkgs.nixlore.dev>
References: <338630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338630#issuecomment-2323019981
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, Ceph has successfully compiled and works with d05b6e35734e5555bd071d03752c1e4fd267db46.

By the way sorry for the trouble with the maintainer/nixpkgs stuff, I was hesitant to do that precisely because I wasn't in the maintainer list yet. Took me a bit to sift through all the PRs, nixpkgs docs, and whatnot, but #338657 should be good to go (if you intend to get this in here of course, I don't mind not being a maintainer until 24.11 rolls around ^^").

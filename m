From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 30 May 2025 14:33:16 +0000
Message-ID: <385143.c2922566385@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2922566385
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We won't see any difference in quality of the packages because people still have to learn to patch them after 2 weeks.

This makes it more likely the fix will end up being done by one of the small number of extremely active, experienced Nixpkgs contributors for whom it's easier to fix the problem than ignore it, before those two weeks, rather than a new contributor for whom not having an easy way out might provide the boost they need to get over hesitance to contribute to Nixpkgs for the first time.

> re-assess at the next NixOS release how things are going.

How will we be able to evaluate that? There will be no way to tell how many contributions we would have received without this feature but haven't because of it.

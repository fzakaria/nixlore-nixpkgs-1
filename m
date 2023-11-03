From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Fri, 03 Nov 2023 10:59:16 +0000
Message-ID: <263111.c1792239977@nixpkgs.nixlore.dev>
In-Reply-To: <263111@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#issuecomment-1792239977
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect all relevant commits to be reverted as well, if needed. They are related under one merge anyway, so one would just revert the merge. All of the following commits from future merges will depend on changes done here, so it's not like one could just revert one commit in general (especially the CMake one that changes the build system in use).

Per-commit diffs are much easier to read and understand when their summary states one logical change. They are also useful when you actually encountered an issue and want to find its source (be it by reading the summaries of commits or by using `git bisect`). All of the commits here can be checked out, and qBittorrent can be compiled from all of them (except for Darwin systems, but that's because I don't have a suitable machine at the moment).

That said, I don't care too much about protecting these opinions, so I squashed the commits anyway.

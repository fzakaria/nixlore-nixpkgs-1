From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Fri, 03 Nov 2023 09:06:36 +0000
Message-ID: <263111.c1792084183@nixpkgs.nixlore.dev>
In-Reply-To: <263111@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#issuecomment-1792084183
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example. the “switch to cmake” commit doesn’t make any sense on its own. Nobody is going to say “we need to revert *this* commit but leave everything else in”. So the changes related to qbittorrent should be one commit and then libtorrent another.

The diff will stay just as readable as it is today.

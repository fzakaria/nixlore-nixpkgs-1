From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 09 Nov 2024 23:09:44 +0000
Message-ID: <303849.c2466497453@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2466497453
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those attributes exist and don't work well, so leaving them in a broken state is not helpful.

Agree 100%. In an ideal world maybe we'd have a better mechanism for doing this and we wouldn't be using pkgsCross internally at all. But as it is we rely on these and they're broken, so why not improve them a bit? It seems your changes are quite well-contained, so I'm not as worried about the "virality" of this PR.

It seems that a lot of good changes to the cross machinery stall out because it's hard to gain confidence in them. Maybe that's what's happening here? I'd be happy to help out with testing this on a variety of cross-compilation scenarios if that will improve confidence in the implications of this PR.

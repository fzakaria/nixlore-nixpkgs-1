From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbird: 0.28.8 -> 0.28.9
Date: Sun, 25 Aug 2024 10:55:31 +0000
Message-ID: <337217.c2308779621@nixpkgs.nixlore.dev>
In-Reply-To: <337217@nixpkgs.nixlore.dev>
References: <337217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337217#issuecomment-2308779621
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu I hope it's okay to ping you. :)

Hi there, thanks!

> I would apply as maintainer for both packages, if I knew how to do it, since I use these for work. ^_^

That's easy, first add yourself to the https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix in the first commit, then add yourself to the `meta.maintainers` in the netbird expression along with the version bump in the second commit

Example: https://github.com/NixOS/nixpkgs/pull/325421

See also https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions and https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer

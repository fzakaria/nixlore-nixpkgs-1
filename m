From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 10 Mar 2024 22:37:01 +0000
Message-ID: <289593.c1987386010@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-1987386010
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any problem remaining with this PR before asking a committer to merge it?

I'll merge this as soon as all points are addressed, so that we don't have regressions and/or surprising behaviour by deviating from the upstream documentation without users being aware of that.

> or some concern raised that I've overlooked? Please let me know :)

We still have the issue that we now deviate from the systemd documentation and so far nobody has either commented on [my proposal](https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1501701403) (the "you" in that comment was meant in plural) and/or come up with a better idea.

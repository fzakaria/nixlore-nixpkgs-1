From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 03:16:46 +0000
Message-ID: <289593.c1951621570@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-1951621570
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aszlig, but… those directories are **empty** (as commented and checked by the test, and I'll make it even more obvious by using `rmdir`) and [they are forced on us by systemd](https://discourse.nixos.org/t/hardening-systemd-services/17147/18)

Oh, saw that "Check that they're empty" comment and skipped over it because it looked like a todo-comment, sorry X-D

If that's the case then it's not a big issue, though it is indeed very ugly :-/

Will do a second (and this time full) review with testing later when awake.

From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 22:33:03 +0000
Message-ID: <289593.c1953233856@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-1953233856
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if it requires a release note or not because it's quite a corner case.

IMHO this definitely requires a release note and I would certainly move this to a different pull request because it is not a requirement for supporting `ProtectSystem`/`DynamicUser` and rather a general nice-to-have. Don't get me wrong: I'm very much in support for this change, since I personally had do work around the list/non-list limitation several times, but it's off-topic here in this pull request.

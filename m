From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mypy:_1.10.0_=E2=86=92_1.10.1?=
Date: Thu, 11 Jul 2024 20:14:39 +0000
Message-ID: <324867.c2223844854@nixpkgs.nixlore.dev>
In-Reply-To: <324867@nixpkgs.nixlore.dev>
References: <324867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324867#issuecomment-2223844854
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you merge directly to master? It looks like ~18k rebuilds, [at a glance](https://gist.github.com/GrahamcOfBorg/ff41e3aa576851ee9f60744dcafa9bfa).

Ah.  There must have been a race-condition with another commit which changed the number of rebuilds, as [the initial `nixpkgs-review` runs] and ofborg only reported 200ish rebuilds, so I (mistakenly?) thought the huge number of rebuilds on `staging` was due to a commit which was in there but not on master

[the initial `nixpkgs-review` runs]: https://github.com/NixOS/nixpkgs/pull/324867#issuecomment-2211284331

From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: 1.2.8 -> 1.2.10
Date: Thu, 17 Apr 2025 15:35:35 +0000
Message-ID: <399411.c2813345341@nixpkgs.nixlore.dev>
In-Reply-To: <399411@nixpkgs.nixlore.dev>
References: <399411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399411#issuecomment-2813345341
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any specific requirements to become a maintainer?

Yes, though the bar is not high. Just take a look [at this document](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).

> Also, since the Bun package is derived from the official distribution, what challenges might we face in merging such PR?

Things may break somehow (you never know), it is better to test if the package builds and runs properly before merging, even if it is a static binary. Things could change in the way the binary is compiled for example. Better safe than sorry.

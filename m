From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix coturn configuration
Date: Sun, 17 Nov 2024 20:05:42 +0000
Message-ID: <356267.c2481512468@nixpkgs.nixlore.dev>
In-Reply-To: <356267@nixpkgs.nixlore.dev>
References: <356267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356267#issuecomment-2481512468
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for the PR. Since the path alone isn't a secret I think it would be better and easier to not even use `replaceSecret` but set the path directly in line 122

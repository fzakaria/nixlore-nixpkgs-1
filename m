From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickhouse: 23.3.13.6 -> 23.10.3.5
Date: Wed, 15 Nov 2023 00:23:13 +0000
Message-ID: <267033.c1811603519@nixpkgs.nixlore.dev>
In-Reply-To: <267033@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033#issuecomment-1811603519
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new version brings a lot of improvements, and I'm not sure how popular running clickhouse on darwin is. I'm tempted to drop Darwin from the list of supported platforms for this PR - it shouldn't block other platforms and people could still revert to an old nixpkgs checkout.

Sounds reasonable. The way to go is `meta.broken = stdenv.isDarwin`, `meta.platforms` is for marking in-principle support.

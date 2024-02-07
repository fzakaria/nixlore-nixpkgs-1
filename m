From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snicat: set ldflags
Date: Wed, 07 Feb 2024 10:02:58 +0000
Message-ID: <286756.r1867401954@nixpkgs.nixlore.dev>
In-Reply-To: <286756@nixpkgs.nixlore.dev>
References: <286756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286756#pullrequestreview-1867401954
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested, still working, and looks much nicer! LGTM

Result of `nixpkgs-review pr 286756` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- snicat
```
./results/snicat/bin/sc <hostname> <port>
version: v0.0.1
commit: unknown
```

Reviewed-by: felixalbrigtsen <felixalbrigtsen@users.noreply.github.com>

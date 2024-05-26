From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motif: fix build with clang
Date: Sun, 26 May 2024 09:25:38 +0000
Message-ID: <302635.r2079554908@nixpkgs.nixlore.dev>
In-Reply-To: <302635@nixpkgs.nixlore.dev>
References: <302635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302635#pullrequestreview-2079554908
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- cernlib

  1 package failed to build:

- xbill

  4 packages built:

- catclock
- motif
- nedit
- snd

xbill is unrelated. broken due to configure script etc.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>

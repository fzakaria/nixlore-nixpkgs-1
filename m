From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 4.2.2 -> 4.2.3
Date: Sat, 30 Mar 2024 22:17:49 +0000
Message-ID: <299823.r1970064129@nixpkgs.nixlore.dev>
In-Reply-To: <299823@nixpkgs.nixlore.dev>
References: <299823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299823#pullrequestreview-1970064129
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review happy on Linux x86_64 and aarch64, no new build failure. Played a bit with a upx with no issue.

Result of `nixpkgs-review pr 299823` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- peazip

  5 packages built:

- c64-debugger
- libtcod
- teensyduino
- upx
- vlang

Result of `nixpkgs-review pr 299823` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- peazip

  7 packages built:

- brogue
- c64-debugger
- libtcod
- retdec
- teensyduino
- upx
- vlang

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>

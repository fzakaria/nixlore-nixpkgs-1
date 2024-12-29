From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libretro: fix build with GCC 14
Date: Sun, 29 Dec 2024 02:27:53 +0000
Message-ID: <368955.r2524873132@nixpkgs.nixlore.dev>
In-Reply-To: <368955@nixpkgs.nixlore.dev>
References: <368955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368955#pullrequestreview-2524873132
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like, at least for the 2 I tried, that rather than pinning to gcc13 can add `env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";` instead. still not great but slightly better than pinning to an old compiler / toolchain.

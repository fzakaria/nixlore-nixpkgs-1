From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poco: 1.13.3 -> 1.14.1
Date: Sat, 15 Feb 2025 12:19:59 +0000
Message-ID: <369312.c2660896222@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312#issuecomment-2660896222
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This  update actually fixes compilation of poco on darwin, as it includes [this fix](https://github.com/cdigruttola/poco/commit/3b79a51722cc2b6bd9484e0c004b17161e61af96), which previously prevented compilation with clang 19. Since I would like to port mumble and ioquake3 which depend on this, is there something I can do to get this moving forward?

I noticed that there is actually already a 1.14.1 release of poco, maybe updating to that could help?

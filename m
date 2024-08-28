From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: only build with valgrind if available on host platform
Date: Wed, 28 Aug 2024 23:05:09 +0000
Message-ID: <337065.r2267376283@nixpkgs.nixlore.dev>
In-Reply-To: <337065@nixpkgs.nixlore.dev>
References: <337065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337065#pullrequestreview-2267376283
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As detailed in my comment, the `(lib.mesonEnable "valgrind" false)` part needs fixing. Other than that it LGTM. Will try to build it on riscv64-linux as well.

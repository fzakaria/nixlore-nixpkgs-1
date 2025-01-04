From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy{27,310}: 7.3.12 -> 7.3.17
Date: Sat, 04 Jan 2025 13:05:56 +0000
Message-ID: <370527.c2571282921@nixpkgs.nixlore.dev>
In-Reply-To: <370527@nixpkgs.nixlore.dev>
References: <370527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370527#issuecomment-2571282921
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just GCC 14 again, needs `NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types"`.
By the way, I recently found ansi2txt (from the colorized-logs package), which can remove color codes from the log.

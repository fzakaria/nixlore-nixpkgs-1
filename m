From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assimp: drop outdated "-Wno-error=free-nonheap-object" for riscv
Date: Thu, 28 Mar 2024 19:02:13 +0000
Message-ID: <298999.c2025911572@nixpkgs.nixlore.dev>
In-Reply-To: <298999@nixpkgs.nixlore.dev>
References: <298999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298999#issuecomment-2025911572
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Builds natively on riscv64-linux and through cross-compilation from x86_64-linux.

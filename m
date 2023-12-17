From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: drop libatomic workaround for riscv
Date: Sun, 17 Dec 2023 14:52:43 +0000
Message-ID: <274827.r1785456039@nixpkgs.nixlore.dev>
In-Reply-To: <274827@nixpkgs.nixlore.dev>
References: <274827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274827#pullrequestreview-1785456039
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good but I cannot test it with buildPlatform=riscv64-linux because gcc 13 is broken https://matrix.to/#/%23riscv%3Anixos.org/%242XpMACcsFmOqSrrZAqtXvFAC8aXvjGU1hDmx9P5ZghE?via=nixos.org&via=matrix.org&via=nixos.dev

Reviewed-by: fgaz <fgaz@users.noreply.github.com>

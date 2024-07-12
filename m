From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/stdenv/generic/setup.sh: fix unbound variables and pass ShellCheck checks
Date: Fri, 12 Jul 2024 16:14:11 +0000
Message-ID: <298831.c2225906624@nixpkgs.nixlore.dev>
In-Reply-To: <298831@nixpkgs.nixlore.dev>
References: <298831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298831#issuecomment-2225906624
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and dropped ` pkgs/stdenv/generic/setup.sh: fix unbound variable NIX_LOG_FD ` because there's now `nixLog` which has `if [[ -n "${NIX_LOG_FD:-}" ]]; then`

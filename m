From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix linking with `lld` 17+
Date: Tue, 21 May 2024 06:46:40 +0000
Message-ID: <309887.c2121869854@nixpkgs.nixlore.dev>
In-Reply-To: <309887@nixpkgs.nixlore.dev>
References: <309887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309887#issuecomment-2121869854
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC This has also been an issue in Gentoo. This patch removes the terminfo dependency from LLVM to at least reduce the amount of undefined symbols that need to be ignored to build LLVM with curses support:
- https://github.com/llvm/llvm-project/pull/92865

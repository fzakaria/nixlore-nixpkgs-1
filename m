From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: 5.4.6 -> 5.6.0
Date: Sat, 02 Mar 2024 17:09:31 +0000
Message-ID: <291205.c1974854144@nixpkgs.nixlore.dev>
In-Reply-To: <291205@nixpkgs.nixlore.dev>
References: <291205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291205#issuecomment-1974854144
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tukaani-project/xz/commit/6daa4d0ea46a8441f21f609149f3633158bf4704 `xz: Use threaded mode by defaut (as if --threads=0 was used). ` upstream change caused the test failures in `libbacktrace`. Added the same comment to https://github.com/ianlancetaylor/libbacktrace/issues/118#issuecomment-1974850483

Proposed `libbacktrace` workaround by forcing single-threaded mode as:
- https://github.com/NixOS/nixpkgs/pull/292828

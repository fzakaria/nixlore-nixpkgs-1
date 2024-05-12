From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: Fix build with lld 16
Date: Sun, 12 May 2024 04:50:43 +0000
Message-ID: <310989.c2106117853@nixpkgs.nixlore.dev>
In-Reply-To: <310989@nixpkgs.nixlore.dev>
References: <310989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310989#issuecomment-2106117853
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks. perhaps the version checks in some of the PRs i reviewed were off by one then. #309884

@annaleeleaves I mentioned in the commit message in #309884: `--no-undefined-version` was demoted to a warning for `lld` 16 (https://github.com/llvm/llvm-project/issues/61208, https://github.com/llvm/llvm-project/commit/c1949c6a310ae965be4995f46e9b47c56dc5f05f). This is why the darwin stdenv hasn't started hitting these issues yet.

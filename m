From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 23:07:24 +0000
Message-ID: <391407.c2741855010@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741855010
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Patryk27 I currently have NixPkgs open in a project within emacs30. I have LSP running, and it's throwing zero errors anywhere, and LSP is working perfectly. This is before the patch is applied. I suspect that you have an error with the language server itself and not emacs, unless this patch is strictly for building emacs within llvm in which you should be using `_DARWIN_UNLIMITED_SELECT` instead of `DARWIN_UNLIMITED_SELECT` as per apple's documentation.

https://developer.apple.com/library/archive/documentation/System/Conceptual/ManPages_iPhoneOS/man2/select.2.html

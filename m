From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl540Packages.BioDBHTS: fix build for latest GCC
Date: Sun, 01 Jun 2025 08:59:43 +0000
Message-ID: <412878.c2926853364@nixpkgs.nixlore.dev>
In-Reply-To: <412878@nixpkgs.nixlore.dev>
References: <412878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412878#issuecomment-2926853364
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing #412392 in production showed this package failed to compile. We remove an older fix.

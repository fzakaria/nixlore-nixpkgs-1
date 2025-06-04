From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atf
Date: Wed, 04 Jun 2025 21:33:38 +0000
Message-ID: <413910.c2941563327@nixpkgs.nixlore.dev>
In-Reply-To: <413910@nixpkgs.nixlore.dev>
References: <413910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413910#issuecomment-2941563327
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like adding flags to `configureFlags` fixes the issue, see #414036.
Source of inspiration: [github.com/search](https://github.com/search?q=kyua_cv_getopt_plus%3Dyes&type=code).

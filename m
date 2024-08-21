From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: add tests
Date: Wed, 21 Aug 2024 11:42:16 +0000
Message-ID: <331469.c2301847183@nixpkgs.nixlore.dev>
In-Reply-To: <331469@nixpkgs.nixlore.dev>
References: <331469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331469#issuecomment-2301847183
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is slow because it uses MLton, which is a *very* slow whole-program compiler - and completely sequential. Makefile-level parallelisation would not help.

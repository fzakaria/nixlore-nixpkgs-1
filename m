From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypy: 7.3.17 -> 7.3.19
Date: Sun, 01 Jun 2025 09:10:57 +0000
Message-ID: <393847.c2926870710@nixpkgs.nixlore.dev>
In-Reply-To: <393847@nixpkgs.nixlore.dev>
References: <393847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393847#issuecomment-2926870710
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7ecebd4a14589e16f2800b63506fa919bf53f413 this caused eval regression on `pythonInterpreters.pypy310_prebuilt.tests.test-packageOverrides`. Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/412881

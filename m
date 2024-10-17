From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Thu, 17 Oct 2024 03:06:04 +0000
Message-ID: <327052.c2418400598@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2418400598
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, that doesn't seem like the problem:

`/nix/store/qkjcgnzm56frvkvsm4q66bf75bq9z6v2-stdenv-darwin/setup: line 1720: 71274 Segmentation fault: 11  ./test-z3 -a`

The actual test runner isn't even run in parallel!

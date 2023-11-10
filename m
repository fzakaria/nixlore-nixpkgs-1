From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin-utils: fix build with clang 16
Date: Fri, 10 Nov 2023 06:59:02 +0000
Message-ID: <266589.c1805201731@nixpkgs.nixlore.dev>
In-Reply-To: <266589@nixpkgs.nixlore.dev>
References: <266589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266589#issuecomment-1805201731
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266589` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- bonmin

  2 packages failed to build:

- haskellPackages.coinor-clp
- haskellPackages.coinor-clp.doc

  3 packages built:

- clp
- fast-downward
- osi

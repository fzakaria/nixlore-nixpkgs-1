From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbc: fix build with clang 16
Date: Tue, 05 Dec 2023 05:42:06 +0000
Message-ID: <272185.r1763997220@nixpkgs.nixlore.dev>
In-Reply-To: <272185@nixpkgs.nixlore.dev>
References: <272185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272185#pullrequestreview-1763997220
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. x64 darwin builds, programs in bin/ start. one nit described inline.

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- bonmin

  3 packages failed to build:

- or-tools
- or-tools.python (python311Packages.ortools ,python311Packages.ortools.python)
- python310Packages.ortools (python310Packages.ortools.python)

  2 packages built:

- cbc
- minizinc

Reviewed-by: ghost <ghost@users.noreply.github.com>

From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/README.md: encourage notifying maintainers
Date: Tue, 01 Jul 2025 04:23:51 +0000
Message-ID: <421387.patch.9ff638701ea5@nixpkgs.nixlore.dev>
In-Reply-To: <421387@nixpkgs.nixlore.dev>
References: <421387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421387/commits/9ff638701ea5786359a13c32c376153e1959fc68
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/README.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/README.md b/maintainers/README.md
index 70687604b611..d1e9433f909f 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -49,6 +49,7 @@ The maintainer is welcome to come back at any time.
 ## Tools for maintainers
 
 When a pull request is made against a package, nixpkgs CI will notify the appropriate maintainer(s) by trying to correlate the files the PR touches with the packages that need rebuilding.
+This process is subject to error however, so we encourage PR authors to notify the appropriate people.
 
 Maintainers can also invoke the [nixpkgs-merge-bot](https://github.com/nixos/nixpkgs-merge-bot) to merge pull requests targeting packages they are the maintainer of, which satisfy the current security [constraints](https://github.com/NixOS/nixpkgs-merge-bot/blob/main/README.md#constraints).
 Examples: [#397273](https://github.com/NixOS/nixpkgs/pull/397273#issuecomment-2789382120) and [#377027](https://github.com/NixOS/nixpkgs/pull/377027#issuecomment-2614510869)

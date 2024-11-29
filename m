From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [24.11] Revert "nginx: upgrade pcre to pcre2"
Date: Fri, 29 Nov 2024 18:17:34 +0000
Message-ID: <360184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360184
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit https://github.com/NixOS/nixpkgs/commit/861b05cff266cb78a2fd7204bb9476f4e82549a5.

See https://github.com/NixOS/nixpkgs/pull/355989 & https://github.com/NixOS/nixpkgs/pull/360008. The pcre2 switch seems to needs more testing and polish.

If we can be certain #360008 fixes the issue, we can also merge and backport that PR instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/360184
base-commit: c087c53eebb6de092103fb7812c50cceb482c8c6

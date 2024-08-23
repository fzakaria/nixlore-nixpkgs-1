From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests.stdenv: Easier to override `stdenv`
Date: Fri, 23 Aug 2024 18:56:23 +0000
Message-ID: <336837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336837
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also getting rid of `pkgsStructuredAttrs` because tests for the whole
`structuredAttrs` dependency tree don't belong here and should be split
in to a different test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/336837
base-commit: 36a13f9f210660a2f221f0773d0e819cac3e9261

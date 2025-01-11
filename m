From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] [Backport release-24.11] workflows: small refactors
Date: Sat, 11 Jan 2025 14:12:02 +0000
Message-ID: <372939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372939
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #371216. I left out the two commits touching only the periodic-merge workflow, because this is a scheduled workflow running only from the master branch anyway.

With this, we don't have any diff between the workflow files on master and release-24.11 right now, except for the periodic-merge ofc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/372939
base-commit: e2e9bcba0031a21f7597ec8fac0909619028a73d

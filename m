From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] workflows: switch to NIXPKGS_CI specific variables
Date: Wed, 15 Jan 2025 05:06:31 +0000
Message-ID: <373935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373935
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow GitHub to run actions on those commits, specifically Eval action. Currently as these merges are commited by `github-actions`, Eval doesn't run on the commits. 

ie, https://github.com/NixOS/nixpkgs/actions/runs/12646467735/job/35237397411?pr=371701 Processing failed due to https://github.com/NixOS/nixpkgs/commit/fa2d66f36366a6f04bdd3beec4936001f9a623ad commit was done by github-actions.

With this every periodic merge will be authored and commited by the nixpkgs-ci bot.

Supercedes https://github.com/NixOS/nixpkgs/pull/372041 

Relevant org discussion: https://github.com/NixOS/org/issues/54

PR created from a NixOS/nixpkgs branch as to make it easier to test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373935
base-commit: e6b98fad93f8c937bc20ee3fbc2e1897266fe59c

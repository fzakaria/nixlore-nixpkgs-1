From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-25.05] gleam: 1.10.0 -> 1.11.1
Date: Sat, 14 Jun 2025 19:35:23 +0000
Message-ID: <416779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416779
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport, since bot failed with merge conflict. Did a separate backport for the maintainer change - let me know if I should squash it instead. I also chose to skip the intermediary backport from 1.10.0 -> 1.11.0.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/416779
base-commit: fcfb773595d5d62a78304cdfe76fd0e6daf428e7

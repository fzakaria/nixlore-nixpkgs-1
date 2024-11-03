From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Sun, 03 Nov 2024 22:17:53 +0000
Message-ID: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An implementation of a redirects system to keep track of changes in the documentation such that old links don't break. Such a system will enable free movement of pages in the future without fear of breaking links; while also allowing us to catch old breakages retrospectively -- in a follow-up PR :D

PS: Commits will be squashed once the PR is marked for review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/353513
base-commit: 212dcb403ee725448288fd36548cbb3a43496d94

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert #320852: Clean up cross bootstrapping
Date: Fri, 21 Jun 2024 05:50:16 +0000
Message-ID: <321435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321435
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It rebuilt stdenv on *-darwin; we can't do that in nixpkgs master.

This reverts commit 2f20501c5f188ab0c4c430519ce77bc6b988202b, reversing changes made to fd469c24af2e16aad2c2b4fc90fc8c74af36e773.

_The usual checklist doesn't really apply here._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/321435
base-commit: 168a8ce3b9733795ff4768c5ed03c67ef8c3739a

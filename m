From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos: support dm-verity"
Date: Thu, 05 Sep 2024 19:57:51 +0000
Message-ID: <339886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339886
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#336983

@nikstur and I had some thoughts on the PR that we didn't get to share in the original PR before it was merged. It seems easiest to just revert it and get the changes in after some discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/339886
base-commit: 8edc668914d98186a4d63dd649c189b3458cf10a

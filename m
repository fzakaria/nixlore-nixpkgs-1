From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "bazecor: init at 1.3.2"
Date: Tue, 21 Nov 2023 14:02:48 +0000
Message-ID: <268964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#254716

This package is a duplicate of the existing `bazecor` top-level attribute and merging it broke the pkgs/by-name CI test.

Additionally, the version submitted is older than the version we already have.

**When merging, use squash and insert the reason into the commit message**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268964
base-commit: 9eeff99577de6c31b3d3440919dce25db55219ca

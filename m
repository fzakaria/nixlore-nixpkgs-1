From: =?utf-8?q?Robert_Sch=C3=BCtz?= <github@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "lean-language-server: init at 3.4.0"
Date: Mon, 30 Oct 2023 22:16:57 +0000
Message-ID: <264468.patch.936f24ed009f@nixpkgs.nixlore.dev>
In-Reply-To: <264468@nixpkgs.nixlore.dev>
References: <264468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264468/commits/936f24ed009fa043db972c45d4695eaf65224a56
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |     1 -
 .../node-packages/node-packages.nix           | 11335 +++++++---------
 2 files changed, 5170 insertions(+), 6166 deletions(-)

[nixlore: this patch is 994249 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/936f24ed009fa043db972c45d4695eaf65224a56.patch

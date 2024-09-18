From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] draupnir: init at 2.0.0-beta.6
Date: Wed, 18 Sep 2024 22:31:19 +0000
Message-ID: <342893.patch.c9192412525c@nixpkgs.nixlore.dev>
In-Reply-To: <342893@nixpkgs.nixlore.dev>
References: <342893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342893/commits/c9192412525cedcf2e990641ee448ef2944a20ea
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../better-sqlite3-dynamic-link.patch         |   33 +
 pkgs/by-name/dr/draupnir/package-lock.json    | 7274 +++++++++++++++++
 pkgs/by-name/dr/draupnir/package.nix          |   85 +
 pkgs/by-name/dr/draupnir/remove-yarn.patch    |   32 +
 4 files changed, 7424 insertions(+)
 create mode 100644 pkgs/by-name/dr/draupnir/better-sqlite3-dynamic-link.patch
 create mode 100644 pkgs/by-name/dr/draupnir/package-lock.json
 create mode 100644 pkgs/by-name/dr/draupnir/package.nix
 create mode 100644 pkgs/by-name/dr/draupnir/remove-yarn.patch

[nixlore: this patch is 281723 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/dr/draupnir/better-sqlite3-dynamic-link.patch b/pkgs/by-name/dr/draupnir/better-sqlite3-dynamic-link.patch
diff --git a/pkgs/by-name/dr/draupnir/package-lock.json b/pkgs/by-name/dr/draupnir/package-lock.json
diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
diff --git a/pkgs/by-name/dr/draupnir/remove-yarn.patch b/pkgs/by-name/dr/draupnir/remove-yarn.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/c9192412525cedcf2e990641ee448ef2944a20ea.patch

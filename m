From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] polis: init at unstable-2024-06-22
Date: Fri, 28 Jun 2024 05:56:16 +0000
Message-ID: <323093.patch.73c220a0223c@nixpkgs.nixlore.dev>
In-Reply-To: <323093@nixpkgs.nixlore.dev>
References: <323093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323093/commits/73c220a0223ce76401ed886318c95b63edb2dcf1
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Julien Malka <julien@malka.sh>
---
 .../client-participation-package-lock.json    | 6668 +++++++++++++++++
 .../by-name/po/polis/generated/createHome.nix |  110 +
 .../by-name/po/polis/generated/deps.lock.json |  429 ++
 pkgs/by-name/po/polis/generated/source.json   |    5 +
 pkgs/by-name/po/polis/generated/utils.nix     |   31 +
 pkgs/by-name/po/polis/package.nix             |  196 +
 pkgs/by-name/po/polis/update.sh               |   42 +
 pkgs/by-name/po/polis/updateScriptUtils.nix   |   40 +
 8 files changed, 7521 insertions(+)
 create mode 100644 pkgs/by-name/po/polis/generated/client-participation-package-lock.json
 create mode 100644 pkgs/by-name/po/polis/generated/createHome.nix
 create mode 100644 pkgs/by-name/po/polis/generated/deps.lock.json
 create mode 100644 pkgs/by-name/po/polis/generated/source.json
 create mode 100644 pkgs/by-name/po/polis/generated/utils.nix
 create mode 100644 pkgs/by-name/po/polis/package.nix
 create mode 100755 pkgs/by-name/po/polis/update.sh
 create mode 100755 pkgs/by-name/po/polis/updateScriptUtils.nix

[nixlore: this patch is 332297 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/po/polis/generated/client-participation-package-lock.json b/pkgs/by-name/po/polis/generated/client-participation-package-lock.json
diff --git a/pkgs/by-name/po/polis/generated/createHome.nix b/pkgs/by-name/po/polis/generated/createHome.nix
diff --git a/pkgs/by-name/po/polis/generated/deps.lock.json b/pkgs/by-name/po/polis/generated/deps.lock.json
diff --git a/pkgs/by-name/po/polis/generated/source.json b/pkgs/by-name/po/polis/generated/source.json
diff --git a/pkgs/by-name/po/polis/generated/utils.nix b/pkgs/by-name/po/polis/generated/utils.nix
diff --git a/pkgs/by-name/po/polis/package.nix b/pkgs/by-name/po/polis/package.nix
diff --git a/pkgs/by-name/po/polis/update.sh b/pkgs/by-name/po/polis/update.sh
diff --git a/pkgs/by-name/po/polis/updateScriptUtils.nix b/pkgs/by-name/po/polis/updateScriptUtils.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/73c220a0223ce76401ed886318c95b63edb2dcf1.patch

From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] added appium drivers
Date: Tue, 04 Mar 2025 12:49:30 +0000
Message-ID: <387005.patch.5804df1e81fc@nixpkgs.nixlore.dev>
In-Reply-To: <387005@nixpkgs.nixlore.dev>
References: <387005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387005/commits/5804df1e81fc8d5d8be647da3a0742baa97aa228
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../appium-uiautomator2-driver/default.nix    |    23 +
 .../package-lock.json                         | 16515 +++++++++++++++
 .../appium-xcuitest-driver/default.nix        |    23 +
 .../appium-xcuitest-driver/package-lock.json  | 16761 ++++++++++++++++
 pkgs/by-name/ap/appium/package.nix            |     3 +-
 5 files changed, 33323 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/default.nix
 create mode 100644 pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/package-lock.json
 create mode 100644 pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/default.nix
 create mode 100644 pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/package-lock.json

[nixlore: this patch is 1176699 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/default.nix b/pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/default.nix
diff --git a/pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/package-lock.json b/pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/package-lock.json
diff --git a/pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/default.nix b/pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/default.nix
diff --git a/pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/package-lock.json b/pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/package-lock.json
diff --git a/pkgs/by-name/ap/appium/package.nix b/pkgs/by-name/ap/appium/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5804df1e81fc8d5d8be647da3a0742baa97aa228.patch

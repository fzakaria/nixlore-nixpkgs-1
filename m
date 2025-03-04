From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] updates appium to 3.5.2 + extensions update
Date: Tue, 04 Mar 2025 12:49:41 +0000
Message-ID: <387005.patch.446902a8ed55@nixpkgs.nixlore.dev>
In-Reply-To: <387005@nixpkgs.nixlore.dev>
References: <387005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387005/commits/446902a8ed55f8302d86144c19d3ed1cf994d7a5
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../appium-unwrapped/Disable-writable.patch   |    22 -
 .../ap/appium-unwrapped/package-lock.json     | 27670 ++++++++--------
 pkgs/by-name/ap/appium-unwrapped/package.nix  |    19 +-
 .../appium-uiautomator2-driver/default.nix    |     8 +-
 .../package-lock.json                         | 11286 ++++---
 .../appium-xcuitest-driver/default.nix        |     8 +-
 .../appium-xcuitest-driver/package-lock.json  |  9985 +++---
 7 files changed, 23679 insertions(+), 25319 deletions(-)
 delete mode 100644 pkgs/by-name/ap/appium-unwrapped/Disable-writable.patch

[nixlore: this patch is 2597493 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ap/appium-unwrapped/Disable-writable.patch b/pkgs/by-name/ap/appium-unwrapped/Disable-writable.patch
diff --git a/pkgs/by-name/ap/appium-unwrapped/package-lock.json b/pkgs/by-name/ap/appium-unwrapped/package-lock.json
diff --git a/pkgs/by-name/ap/appium-unwrapped/package.nix b/pkgs/by-name/ap/appium-unwrapped/package.nix
diff --git a/pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/default.nix b/pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/default.nix
diff --git a/pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/package-lock.json b/pkgs/by-name/ap/appium/extensions/appium-uiautomator2-driver/package-lock.json
diff --git a/pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/default.nix b/pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/default.nix
diff --git a/pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/package-lock.json b/pkgs/by-name/ap/appium/extensions/appium-xcuitest-driver/package-lock.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/446902a8ed55f8302d86144c19d3ed1cf994d7a5.patch

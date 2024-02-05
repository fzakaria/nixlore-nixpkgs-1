From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages.appium-{chromium-,espresso-,gecko,mac2-,safari-,uiautomator2-,xcuitest-}driver: init
Date: Mon, 05 Feb 2024 10:47:06 +0000
Message-ID: <286471.patch.b2fb6c08fac0@nixpkgs.nixlore.dev>
In-Reply-To: <286471@nixpkgs.nixlore.dev>
References: <286471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286471/commits/b2fb6c08fac0f86f9f8123ea04fa558f6fb0c833
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    7 +
 .../node-packages/node-packages.nix           | 9363 +++++++++++++----
 pkgs/development/node-packages/overrides.nix  |   18 +
 3 files changed, 7188 insertions(+), 2200 deletions(-)

[nixlore: this patch is 609607 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b2fb6c08fac0f86f9f8123ea04fa558f6fb0c833.patch

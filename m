From: "Aly Raffauf" <aly@raffauflabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt: install kio when qt.platformTheme = "kde"
Date: Tue, 10 Dec 2024 21:01:25 +0000
Message-ID: <364032.patch.5f2e9e2c07fe@nixpkgs.nixlore.dev>
In-Reply-To: <364032@nixpkgs.nixlore.dev>
References: <364032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364032/commits/5f2e9e2c07feae3b0bd1e71c491f1a016a17d8b2
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index fb10ef5c3238..ee771698323e 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -18,6 +18,7 @@ let
       qt6Packages.qt6gtk2
     ];
     kde = [
+      libsForQt5.kio
       libsForQt5.plasma-integration
       libsForQt5.systemsettings
     ];

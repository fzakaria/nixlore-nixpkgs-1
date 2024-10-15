From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ibis-framework: add missing dep to duckdb optional-dependencies
Date: Tue, 15 Oct 2024 18:50:42 +0000
Message-ID: <348856.patch.045a6d4fec57@nixpkgs.nixlore.dev>
In-Reply-To: <348856@nixpkgs.nixlore.dev>
References: <348856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348856/commits/045a6d4fec57074be811f1adfe173114a5e43c28
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 16f3e395e762..747bc87a64bd 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -213,6 +213,7 @@ buildPythonPackage rec {
       pyarrow
       pyarrow-hotfix
       numpy
+      packaging
       pandas
       rich
     ];

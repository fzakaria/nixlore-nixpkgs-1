From: "CharredLee" <gcc2hq@virginia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.xgi: init at 0.10
Date: Sat, 19 Apr 2025 22:44:01 +0000
Message-ID: <400191.patch.ca0de66ad142@nixpkgs.nixlore.dev>
In-Reply-To: <400191@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191/commits/ca0de66ad1424480ea2bcebbe73aad7f697ec49a
X-GitHub-Login: 658060
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a6a77d1ea23..a658ee8d5c51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19004,6 +19004,8 @@ self: super: with self; {
 
   xgboost = callPackage ../development/python-modules/xgboost { inherit (pkgs) xgboost; };
 
+  xgi = callPackage ../development/python-modules/xgi { };
+
   xgrammar = callPackage ../development/python-modules/xgrammar { };
 
   xhtml2pdf = callPackage ../development/python-modules/xhtml2pdf { };

From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python312Packages.afdko: reformat
Date: Thu, 03 Apr 2025 21:35:58 +0000
Message-ID: <395862.patch.5c303ac480ea@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/5c303ac480ead7e65ab96d3ecc4fdcd210348b7c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/afdko/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index a35f0b102ab1..10a8e90fa235 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -64,7 +64,10 @@ buildPythonPackage rec {
     # FIXME: remove in 5.0
     (fetchpatch {
       url = "https://github.com/adobe-type-tools/afdko/commit/3b78bea15245e2bd2417c25ba5c2b8b15b07793c.patch";
-      excludes = [ "CMakeLists.txt" "requirements.txt" ];
+      excludes = [
+        "CMakeLists.txt"
+        "requirements.txt"
+      ];
       hash = "sha256-Ao5AUVm1h4a3qidqlBFWdC7jiXyBfXQEnsT7XsXXXRU=";
     })
   ];

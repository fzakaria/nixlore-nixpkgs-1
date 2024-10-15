From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3{11,12}Packages.mhcflurry: remove unused nose input
Date: Tue, 15 Oct 2024 07:38:16 +0000
Message-ID: <348716.patch.b713071a827e@nixpkgs.nixlore.dev>
In-Reply-To: <348716@nixpkgs.nixlore.dev>
References: <348716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348716/commits/b713071a827ebeeea6df50175ffdd170adb4b1f1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 8574a14dd82a7669253dcff86d94c40b1204a8e3
---
 pkgs/development/python-modules/mhcflurry/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 0f646113ec4d..e27c94704edc 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -15,7 +15,6 @@
   tqdm,
 
   # tests
-  nose,
   pytestCheckHook,
 }:
 

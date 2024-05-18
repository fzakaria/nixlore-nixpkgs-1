From: "MyGitHubBlueberry" <MyGitHubBlueberry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pywal16: init at 3.5.5 Entry in python-packages
Date: Sat, 18 May 2024 14:49:24 +0000
Message-ID: <312684.patch.c243204972b2@nixpkgs.nixlore.dev>
In-Reply-To: <312684@nixpkgs.nixlore.dev>
References: <312684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312684/commits/c243204972b21ea0d32c93e1ad889fa729db44d4
X-GitHub-Login: MyGitHubBlueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 455b2ddbff3b..e249440d65d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12760,6 +12760,8 @@ self: super: with self; {
 
   pywal = callPackage ../development/python-modules/pywal { };
 
+  pywal16 = callPackage ../development/python-modules/pywal16 { };
+
   pywatchman = callPackage ../development/python-modules/pywatchman { };
 
   pywaterkotte = callPackage ../development/python-modules/pywaterkotte { };

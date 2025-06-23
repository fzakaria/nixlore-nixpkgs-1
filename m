From: "Haris" <67912527+HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ansible: add maintainer HarisDotParis to core.nix
Date: Mon, 23 Jun 2025 16:15:32 +0000
Message-ID: <419313.patch.cb5f32005d45@nixpkgs.nixlore.dev>
In-Reply-To: <419313@nixpkgs.nixlore.dev>
References: <419313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419313/commits/cb5f32005d45d5d4495ff8f9322bf9b8d6e1ef06
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 52e1e0cd8dab..6dbecb8103ba 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -105,6 +105,8 @@ buildPythonPackage rec {
     description = "Radically simple IT automation";
     homepage = "https://www.ansible.com";
     license = licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = [
+      HarisDotParis
+    ];
   };
 }

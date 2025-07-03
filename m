From: "Haris" <haris@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: add maintainer HarisDotParis
Date: Thu, 03 Jul 2025 22:07:01 +0000
Message-ID: <422235.patch.c8e94d293b7d@nixpkgs.nixlore.dev>
In-Reply-To: <422235@nixpkgs.nixlore.dev>
References: <422235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422235/commits/c8e94d293b7daa6a3c2ce694c0d58bbea8735329
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-lint/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ansible-lint/package.nix b/pkgs/by-name/an/ansible-lint/package.nix
index e93fa3347c56..e086c375d679 100644
--- a/pkgs/by-name/an/ansible-lint/package.nix
+++ b/pkgs/by-name/an/ansible-lint/package.nix
@@ -95,6 +95,9 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/ansible/ansible-lint";
     changelog = "https://github.com/ansible/ansible-lint/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sengaya ];
+    maintainers = with lib.maintainers; [
+      sengaya
+      HarisDotParis
+    ];
   };
 }

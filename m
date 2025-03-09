From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.jh2: add techknowlogick as maintainer
Date: Sun, 09 Mar 2025 05:16:00 +0000
Message-ID: <388368.patch.270c9a411cbb@nixpkgs.nixlore.dev>
In-Reply-To: <388368@nixpkgs.nixlore.dev>
References: <388368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388368/commits/270c9a411cbbb9122c446a0647cd1cbaeeeb4a11
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jh2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jh2/default.nix b/pkgs/development/python-modules/jh2/default.nix
index edcd828589b0..5b85e75d12aa 100644
--- a/pkgs/development/python-modules/jh2/default.nix
+++ b/pkgs/development/python-modules/jh2/default.nix
@@ -50,6 +50,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/jawah/h2";
     changelog = "https://github.com/jawah/h2/blob/${src.rev}/CHANGELOG.rst";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      techknowlogick
+    ];
   };
 }

From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.hikari: add sigmanificient to maintainers
Date: Sat, 20 Jul 2024 16:37:44 +0000
Message-ID: <328696.patch.9881658a3761@nixpkgs.nixlore.dev>
In-Reply-To: <328696@nixpkgs.nixlore.dev>
References: <328696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328696/commits/9881658a3761be8814c3959f019c970d8a0a01cd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hikari/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
index b3d2807912f3..ad275e5e3800 100644
--- a/pkgs/development/python-modules/hikari/default.nix
+++ b/pkgs/development/python-modules/hikari/default.nix
@@ -73,6 +73,6 @@ buildPythonPackage rec {
     homepage = "https://www.hikari-py.dev/";
     changelog = "https://github.com/hikari-py/hikari/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ tomodachi94 ];
+    maintainers = with maintainers; [ tomodachi94 sigmanificient ];
   };
 }

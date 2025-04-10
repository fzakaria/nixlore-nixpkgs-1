From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux-pam: change of license due to gdbm
Date: Thu, 10 Apr 2025 14:31:33 +0000
Message-ID: <397693.patch.9a6a8cb35521@nixpkgs.nixlore.dev>
In-Reply-To: <397693@nixpkgs.nixlore.dev>
References: <397693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397693/commits/9a6a8cb35521f66b581a12f67a821f7dadb762a7
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index 36b4f06e2394..d148ab9e9215 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/linux-pam/linux-pam";
     description = "Pluggable Authentication Modules, a flexible mechanism for authenticating user";
     platforms = platforms.linux;
-    license = licenses.bsd3;
+    # license = licenses.bsd3; because of gdbm
+    license = licenses.gpl3Plus;
   };
 }

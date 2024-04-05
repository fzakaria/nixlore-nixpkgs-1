From: "not_leader" <not-leader1@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] qpakman: set meta.mainProgram to "qpakman"
Date: Fri, 05 Apr 2024 16:20:02 +0000
Message-ID: <301876.patch.749119d257f9@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/749119d257f9f74954022e507f1b501078f2d2db
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpakman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
index 64182e274e4f..cad8e97b0238 100644
--- a/pkgs/by-name/qp/qpakman/package.nix
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation {
     license = licenses.gpl2Plus;
     maintainers = [ maintainers.not_leader ];
     platforms = platforms.unix;
+    mainProgram = "qpakman";
   };
 }

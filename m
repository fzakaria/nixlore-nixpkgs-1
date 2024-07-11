From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] localsend: Add pandapip1 as maintainer
Date: Thu, 11 Jul 2024 20:35:58 +0000
Message-ID: <326378.patch.dec571e351f2@nixpkgs.nixlore.dev>
In-Reply-To: <326378@nixpkgs.nixlore.dev>
References: <326378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326378/commits/dec571e351f2601a33db62fe987fd3a85a585f10
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/localsend/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
index bd681b74eebb..229c6427a24d 100644
--- a/pkgs/applications/networking/localsend/default.nix
+++ b/pkgs/applications/networking/localsend/default.nix
@@ -94,7 +94,7 @@ let
     homepage = "https://localsend.org/";
     license = licenses.mit;
     mainProgram = "localsend";
-    maintainers = with maintainers; [ sikmir linsui ];
+    maintainers = with maintainers; [ sikmir linsui pandapip1 ];
   };
 in
 if stdenv.isDarwin

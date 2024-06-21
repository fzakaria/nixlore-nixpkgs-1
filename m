From: "Moritz Hedtke" <moritz.hedtke@stud.tu-darmstadt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] step-ca: remove mohe2015 as maintainer
Date: Fri, 21 Jun 2024 10:44:01 +0000
Message-ID: <321477.patch.9e70b38d6ba5@nixpkgs.nixlore.dev>
In-Reply-To: <321477@nixpkgs.nixlore.dev>
References: <321477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321477/commits/9e70b38d6ba5d118c5a73fb0f795c6e619a9e8a5
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
index 7c8f44918506..7fb581daf3e1 100644
--- a/pkgs/tools/security/step-ca/default.nix
+++ b/pkgs/tools/security/step-ca/default.nix
@@ -68,7 +68,6 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       cmcdragonkai
-      mohe2015
       techknowlogick
     ];
   };

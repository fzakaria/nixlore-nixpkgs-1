From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remind: Add afh as another maintainer
Date: Mon, 02 Dec 2024 05:19:21 +0000
Message-ID: <360976.patch.1cadc60c5965@nixpkgs.nixlore.dev>
In-Reply-To: <360976@nixpkgs.nixlore.dev>
References: <360976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360976/commits/1cadc60c596595bdc983db773426de48fd5a4816
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index 92fbbe740539..d0cd03d6329f 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -55,6 +55,7 @@ tcl.mkTclDerivation rec {
     description = "Sophisticated calendar and alarm program for the console";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [
+      afh
       raskin
       kovirobi
     ];

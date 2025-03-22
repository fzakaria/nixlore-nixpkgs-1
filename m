From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] icl: add homepage
Date: Sat, 22 Mar 2025 13:09:07 +0000
Message-ID: <392090.patch.3fdf94339eb3@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/3fdf94339eb336ee15514d7705bad470a42ea7e6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lci/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lc/lci/package.nix b/pkgs/by-name/lc/lci/package.nix
index 11db8b1bf0c8..984c1de5d8b1 100644
--- a/pkgs/by-name/lc/lci/package.nix
+++ b/pkgs/by-name/lc/lci/package.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ readline ];
   meta = {
     description = "Lambda calculus interpreter";
+    homepage = "https://www.chatzi.org/lci/";
     mainProgram = "lci";
     maintainers = with lib.maintainers; [ raskin ];
     platforms = with lib.platforms; linux;

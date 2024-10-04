From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] j: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:09 +0000
Message-ID: <346488.patch.e02243578c70@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/e02243578c70b1859b92c766b7922f938d94dd45
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/j/j/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/j/j/package.nix b/pkgs/by-name/j/j/package.nix
index a832bc953333..f7b36dfa3539 100644
--- a/pkgs/by-name/j/j/package.nix
+++ b/pkgs/by-name/j/j/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://jsoftware.com/";
+    changelog = "https://code.jsoftware.com/wiki/System/ReleaseNotes";
     description = "J programming language, an ASCII-based APL successor";
     longDescription = ''
       J is a high-level, general-purpose programming language that is

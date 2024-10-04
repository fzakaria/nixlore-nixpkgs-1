From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] hexbinhex: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:54 +0000
Message-ID: <346488.patch.7214a4a65889@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/7214a4a6588957490822cf6ecef7cb25ab71e1da
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexbinhex/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/hexbinhex/package.nix b/pkgs/by-name/he/hexbinhex/package.nix
index 8386ee9128dd..7c0a417a84fc 100644
--- a/pkgs/by-name/he/hexbinhex/package.nix
+++ b/pkgs/by-name/he/hexbinhex/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://github.com/dj-on-github/hexbinhex";
+    changelog = "https://github.com/dj-on-github/hexbinhex/releases/tag/${src.rev}";
     description = ''
       Six utility programs to convert between hex, binary, ascii-binary
       and the oddball NIST format for 90B testing.

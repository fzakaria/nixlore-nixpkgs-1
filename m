From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] resolv_wrapper: add meta.changelog
Date: Sun, 28 Jan 2024 16:36:56 +0000
Message-ID: <284567.patch.7e1a6774575c@nixpkgs.nixlore.dev>
In-Reply-To: <284567@nixpkgs.nixlore.dev>
References: <284567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284567/commits/7e1a6774575c8601fe195d9fc140911216d868ba
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/resolv_wrapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/resolv_wrapper/default.nix b/pkgs/development/libraries/resolv_wrapper/default.nix
index 0465aafab51a..5f527457de79 100644
--- a/pkgs/development/libraries/resolv_wrapper/default.nix
+++ b/pkgs/development/libraries/resolv_wrapper/default.nix
@@ -16,5 +16,6 @@ stdenv.mkDerivation rec {
     homepage = "https://git.samba.org/?p=resolv_wrapper.git;a=summary;";
     license = licenses.bsd3;
     platforms = platforms.linux;
+    changelog = "https://git.samba.org/?p=resolv_wrapper.git;a=blob;f=CHANGELOG;hb=HEAD";
   };
 }

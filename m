From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] update license: added the common clause license
Date: Tue, 19 Mar 2024 21:36:11 +0000
Message-ID: <297266.patch.eedaca8ef1b0@nixpkgs.nixlore.dev>
In-Reply-To: <297266@nixpkgs.nixlore.dev>
References: <297266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297266/commits/eedaca8ef1b08b201c1cf135e19488b69f4ba5ad
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                      | 1 +
 pkgs/by-name/vi/vidmerger/package.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 5d4a53851d33..4869d5536e4c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -394,6 +394,7 @@ lib.mapAttrs
     };
     commons-clause = {
       fullName = "Commons Clause License";
+      url = "https://commonsclause.com/";
       free = false;
     };
     cpal10 = {
diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
index 86988b1dbd56..7cdfaf2944d8 100644
--- a/pkgs/by-name/vi/vidmerger/package.nix
+++ b/pkgs/by-name/vi/vidmerger/package.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Merge video & audio files via CLI ";
     homepage = "https://github.com/TGotwig/vidmerger";
-    license = licenses.mit;
+    license = with licenses; [ mit commons-clause ];
     maintainers = with maintainers; [ ByteSudoer ];
     mainProgram = "vidmerger";
   };

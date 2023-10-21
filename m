From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cinny: add ashkitten as maintainer
Date: Sat, 21 Oct 2023 21:03:02 +0000
Message-ID: <262611.patch.601a8b593d5c@nixpkgs.nixlore.dev>
In-Reply-To: <262611@nixpkgs.nixlore.dev>
References: <262611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262611/commits/601a8b593d5c70b531559f05046fbd613ddaaa15
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/cinny/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/cinny/default.nix b/pkgs/applications/networking/instant-messengers/cinny/default.nix
index 336d045b6c16..80042ad30c3b 100644
--- a/pkgs/applications/networking/instant-messengers/cinny/default.nix
+++ b/pkgs/applications/networking/instant-messengers/cinny/default.nix
@@ -32,7 +32,7 @@ buildNpmPackage rec {
   meta = with lib; {
     description = "Yet another Matrix client for the web";
     homepage = "https://cinny.in/";
-    maintainers = with maintainers; [ abbe ];
+    maintainers = with maintainers; [ abbe ashkitten ];
     license = licenses.agpl3Only;
     platforms = platforms.all;
   };

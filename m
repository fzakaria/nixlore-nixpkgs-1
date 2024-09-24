From: "Thom" <136716995+thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] repo name formatting change
Date: Tue, 24 Sep 2024 13:17:33 +0000
Message-ID: <344212.patch.0a7c7459b885@nixpkgs.nixlore.dev>
In-Reply-To: <344212@nixpkgs.nixlore.dev>
References: <344212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344212/commits/0a7c7459b885168e2bf43de4e69c6cfdfb1e59c0
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/tools/misc/isw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/isw/default.nix b/pkgs/tools/misc/isw/default.nix
index 5a071899ce7b..6c4bbb98abdf 100644
--- a/pkgs/tools/misc/isw/default.nix
+++ b/pkgs/tools/misc/isw/default.nix
@@ -9,7 +9,7 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitLab {
     owner = "thom-cameron";
-    repo = pname;
+    repo = "isw";
     rev = version;
     hash = "sha256-1gbh5Bfv/HW+UmHgdLScodPBY4qoOTJtJwMdkOk9/v4=";
   };

From: "Mike Thai" <15115669+m1kethai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm-astronaut: fix meta.homepage url
Date: Wed, 25 Sep 2024 20:23:09 +0000
Message-ID: <344519.patch.880b31fcf78c@nixpkgs.nixlore.dev>
In-Reply-To: <344519@nixpkgs.nixlore.dev>
References: <344519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344519/commits/880b31fcf78c2bb48d39807709f91d261cd74553
X-GitHub-Login: m1kethai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/sddm-astronaut/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/sddm-astronaut/default.nix b/pkgs/data/themes/sddm-astronaut/default.nix
index ef8071f1e858..39064b3c7a8e 100644
--- a/pkgs/data/themes/sddm-astronaut/default.nix
+++ b/pkgs/data/themes/sddm-astronaut/default.nix
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = {
     description = "Modern looking qt6 sddm theme";
-    homepage = "https://github.com/${src.owner}/${pname}";
+    homepage = "https://github.com/${src.owner}/${src.repo}";
     license = lib.licenses.gpl3;
 
     platforms = lib.platforms.linux;

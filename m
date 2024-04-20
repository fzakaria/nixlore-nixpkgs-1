From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] adbtuifm: shorten meta.description attribute
Date: Sat, 20 Apr 2024 08:54:57 +0000
Message-ID: <305495.patch.9e5f017ecc2c@nixpkgs.nixlore.dev>
In-Reply-To: <305495@nixpkgs.nixlore.dev>
References: <305495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305495/commits/9e5f017ecc2cd7d555b88f39888cd71a7e5c90d2
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the description to adhere to the meta guidelines
---
 pkgs/by-name/ad/adbtuifm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adbtuifm/package.nix b/pkgs/by-name/ad/adbtuifm/package.nix
index e13ecdc0a42c..8f8c15c283be 100644
--- a/pkgs/by-name/ad/adbtuifm/package.nix
+++ b/pkgs/by-name/ad/adbtuifm/package.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
   };
   vendorHash = "sha256-voVoowjM90OGWXF4REEevO8XEzT7azRYiDay4bnGBks=";
   meta = with lib; {
-    description = "adbtuifm is a TUI-based file manager for the Android Debug Bridge, to make transfers between the device and client easier";
+    description = "A TUI-based file manager for the Android Debug Bridge";
     homepage = "https://github.com/darkhz/adbtuifm";
     changelog = "https:/github.com/darkhz/adbtuifm/releases/tag/v${version}";
     license = with licenses; [mit];

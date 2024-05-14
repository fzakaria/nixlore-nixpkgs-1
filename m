From: "Malte Poll" <1780588+malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] espanso: add n8henrie as maintainer
Date: Tue, 14 May 2024 19:07:37 +0000
Message-ID: <311724.patch.d4d4513dfb75@nixpkgs.nixlore.dev>
In-Reply-To: <311724@nixpkgs.nixlore.dev>
References: <311724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311724/commits/d4d4513dfb75bd2d9cd614248cd0e9635cb87e26
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/espanso/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
index 14a4e6a25ffc..c8883f36339e 100644
--- a/pkgs/applications/office/espanso/default.nix
+++ b/pkgs/applications/office/espanso/default.nix
@@ -146,7 +146,7 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "espanso";
     homepage = "https://espanso.org";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ kimat pyrox0 ];
+    maintainers = with maintainers; [ kimat pyrox0 n8henrie ];
     platforms = platforms.unix;
     # With apple_sdk_10_12,
     # kCFURLVolumeAvailableCapacityForImportantUsageKey

From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alvr: change maintainers
Date: Thu, 13 Mar 2025 17:26:34 +0000
Message-ID: <389564.patch.4f03df4b5147@nixpkgs.nixlore.dev>
In-Reply-To: <389564@nixpkgs.nixlore.dev>
References: <389564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389564/commits/4f03df4b5147dc942976c9ad8b1c50cf0c8339bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alvr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index 83593f568972..06cbe513917e 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -142,7 +142,10 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/alvr-org/ALVR/releases/tag/v${version}";
     license = licenses.mit;
     mainProgram = "alvr_dashboard";
-    maintainers = with maintainers; [ passivelemon ];
+    maintainers = with maintainers; [
+      luNeder
+      jopejoe1
+    ];
     platforms = platforms.linux;
   };
 }

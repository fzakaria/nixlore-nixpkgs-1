From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimageTools.defaultFhsEnvArgs.multiPkgs: add brolti
Date: Tue, 08 Apr 2025 12:15:32 +0000
Message-ID: <397073.patch.dc617af0c33b@nixpkgs.nixlore.dev>
In-Reply-To: <397073@nixpkgs.nixlore.dev>
References: <397073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397073/commits/dc617af0c33b3d9719de952a1f54784d3149bb25
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 30ecf4fa09f7..9d72bfe6ed98 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -247,6 +247,7 @@ rec {
 
         libsecret # For bitwarden
         libmpg123 # Slippi launcher
+        brotli # TwitchDropsMiner
       ];
   };
 }

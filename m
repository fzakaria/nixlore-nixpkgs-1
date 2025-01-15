From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gradle: Add britter as maintainer
Date: Wed, 15 Jan 2025 16:04:45 +0000
Message-ID: <374095.patch.56a0ac2c9728@nixpkgs.nixlore.dev>
In-Reply-To: <374095@nixpkgs.nixlore.dev>
References: <374095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374095/commits/56a0ac2c97285d1bfdd9adfaa98867d85b106c49
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 5f34894e8dc3..cfdbaa262f0f 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -174,7 +174,7 @@ rec {
           binaryNativeCode
         ];
         license = licenses.asl20;
-        maintainers = with maintainers; [ lorenzleutgeb liff ] ++ lib.teams.java.members;
+        maintainers = with maintainers; [ britter liff lorenzleutgeb ] ++ lib.teams.java.members;
         mainProgram = "gradle";
       } // meta;
     });

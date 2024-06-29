From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CuboCore.coreterminal: mark broken
Date: Sat, 29 Jun 2024 17:33:01 +0000
Message-ID: <323427.patch.2241cf97efaf@nixpkgs.nixlore.dev>
In-Reply-To: <323427@nixpkgs.nixlore.dev>
References: <323427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323427/commits/2241cf97efaf6a9fa233705f296e9b3070973fee
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/264686032/nixlog/1
---
 .../misc/cubocore-packages/coreterminal/default.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/cubocore-packages/coreterminal/default.nix b/pkgs/applications/misc/cubocore-packages/coreterminal/default.nix
index d2dc3599bd34..9ee71cd20296 100644
--- a/pkgs/applications/misc/cubocore-packages/coreterminal/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coreterminal/default.nix
@@ -41,5 +41,7 @@ mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dan4ik605743 ];
     platforms = platforms.linux;
+    broken = true; # At 2024-06-29
+                   # https://hydra.nixos.org/build/264686032/nixlog/1
   };
 }

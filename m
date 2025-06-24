From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bankstown-lv2: add normalcea as maintainer
Date: Tue, 24 Jun 2025 00:51:53 +0000
Message-ID: <419417.patch.85f0d41be6db@nixpkgs.nixlore.dev>
In-Reply-To: <419417@nixpkgs.nixlore.dev>
References: <419417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419417/commits/85f0d41be6db18f9e51e5f5c43f15265051dd72c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bankstown-lv2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bankstown-lv2/package.nix b/pkgs/by-name/ba/bankstown-lv2/package.nix
index 4ae21dc9ea9b..77f5a8d69ff5 100644
--- a/pkgs/by-name/ba/bankstown-lv2/package.nix
+++ b/pkgs/by-name/ba/bankstown-lv2/package.nix
@@ -30,7 +30,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/chadmed/bankstown";
     description = "Halfway-decent three-stage psychoacoustic bass approximation";
     license = licenses.mit;
-    maintainers = with maintainers; [ yuka ];
+    maintainers = with maintainers; [
+      normalcea
+      yuka
+    ];
     platforms = platforms.linux;
   };
 }

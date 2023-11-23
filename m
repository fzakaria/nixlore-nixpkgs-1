From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] openjfx20: EOL
Date: Thu, 23 Nov 2023 16:58:11 +0000
Message-ID: <269464.patch.86afc3a329d9@nixpkgs.nixlore.dev>
In-Reply-To: <269464@nixpkgs.nixlore.dev>
References: <269464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269464/commits/86afc3a329d9f9d0baf7cd7dd094f5ce56fe75ea
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/openjfx/20.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/openjfx/20.nix b/pkgs/development/compilers/openjdk/openjfx/20.nix
index d570db3b9aee..e0e57b3810a3 100644
--- a/pkgs/development/compilers/openjdk/openjfx/20.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/20.nix
@@ -109,6 +109,9 @@ in makePackage {
     license = licenses.gpl2Classpath;
     description = "The next-generation Java client toolkit";
     maintainers = with maintainers; [ abbradar ];
+    knownVulnerabilities = [
+      "This OpenJFX version has reached its end of life."
+    ];
     platforms = platforms.unix;
   };
 }

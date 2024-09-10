From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] userborn: limit to Linux
Date: Tue, 10 Sep 2024 15:30:10 +0000
Message-ID: <341039.patch.7eab263a5d1b@nixpkgs.nixlore.dev>
In-Reply-To: <341039@nixpkgs.nixlore.dev>
References: <341039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341039/commits/7eab263a5d1b8b5dfe39a899dbba1b626dd54ff7
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/userborn/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
index 52cec4019a3c..233a1ebb1264 100644
--- a/pkgs/by-name/us/userborn/package.nix
+++ b/pkgs/by-name/us/userborn/package.nix
@@ -52,6 +52,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/nikstur/userborn";
     description = "Declaratively bear (manage) Linux users and groups";
     license = licenses.mit;
+    platforms = platforms.linux;
     maintainers = with lib.maintainers; [ nikstur ];
     mainProgram = "userborn";
   };

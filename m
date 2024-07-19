From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ciel: add A1ca7raz to maintainers
Date: Fri, 19 Jul 2024 03:00:42 +0000
Message-ID: <328329.patch.0a37af154794@nixpkgs.nixlore.dev>
In-Reply-To: <328329@nixpkgs.nixlore.dev>
References: <328329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328329/commits/0a37af15479404a56397d6e3b6a01b7365575b99
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/ciel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/ciel/default.nix b/pkgs/tools/package-management/ciel/default.nix
index a9c71b5e6b9a..0a282a294f3a 100644
--- a/pkgs/tools/package-management/ciel/default.nix
+++ b/pkgs/tools/package-management/ciel/default.nix
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/AOSC-Dev/ciel-rs";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ yisuidenghua ];
+    maintainers = with maintainers; [ A1ca7raz yisuidenghua ];
     mainProgram = "ciel";
   };
 }

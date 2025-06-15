From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.qtile-extras: add gurjaka to maintainers
Date: Sun, 15 Jun 2025 23:46:21 +0000
Message-ID: <417096.patch.d71305f12822@nixpkgs.nixlore.dev>
In-Reply-To: <417096@nixpkgs.nixlore.dev>
References: <417096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417096/commits/d71305f12822761a5be2e1c7d95b86bd7e0fb653
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile-extras/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index 86686dc27815..2fcba11bede5 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -94,6 +94,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/elParaguayo/qtile-extras";
     changelog = "https://github.com/elParaguayo/qtile-extras/blob/${src.rev}/CHANGELOG";
     license = licenses.mit;
-    maintainers = with maintainers; [ arjan-s ];
+    maintainers = with maintainers; [
+      arjan-s
+      gurjaka
+    ];
   };
 }

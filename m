From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alertmanager-ntfy: 0-unstable-2025-05-31 -> 0-unstable-2025-06-27
Date: Sat, 28 Jun 2025 12:17:15 +0000
Message-ID: <420747.patch.b3dd010e1640@nixpkgs.nixlore.dev>
In-Reply-To: <420747@nixpkgs.nixlore.dev>
References: <420747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420747/commits/b3dd010e164018ab115116253afd4922e47b3d9d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alexbakker/alertmanager-ntfy/compare/76d5f772f70d6915c89da00414c20009b03cc361...dc4ef93f7db7f046a775ef3e4a2a462b2afcec6c
(cherry picked from commit f6583b8133eae0ab5d8b63dd705d1fc42ee7b116)
---
 pkgs/by-name/al/alertmanager-ntfy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alertmanager-ntfy/package.nix b/pkgs/by-name/al/alertmanager-ntfy/package.nix
index c3e2db5b5345..07d19fe9d2f6 100644
--- a/pkgs/by-name/al/alertmanager-ntfy/package.nix
+++ b/pkgs/by-name/al/alertmanager-ntfy/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule {
   pname = "alertmanager-ntfy";
-  version = "0-unstable-2025-05-31";
+  version = "0-unstable-2025-06-27";
 
   src = fetchFromGitHub {
     owner = "alexbakker";
     repo = "alertmanager-ntfy";
-    rev = "76d5f772f70d6915c89da00414c20009b03cc361";
-    hash = "sha256-newJ1fCMEE3gsZncWU899Q6cS6llPNwJlHT7HdLQZf8=";
+    rev = "dc4ef93f7db7f046a775ef3e4a2a462b2afcec6c";
+    hash = "sha256-J+T3Mt+40vhL3DVBKKH86l45AKSlkT7h+TrfhsWwMac=";
   };
 
   vendorHash = "sha256-e1JAoDNm2+xB/bZcEGr5l4+va8GIg1R8pdj3d+/Y+UY=";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberpunk-neon: 0-unstable-2024-09-15 -> 0-unstable-2024-11-07
Date: Sun, 08 Dec 2024 00:41:16 +0000
Message-ID: <362993.patch.cb7661552838@nixpkgs.nixlore.dev>
In-Reply-To: <362993@nixpkgs.nixlore.dev>
References: <362993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362993/commits/cb766155283833b6f53d46f3195c0dd58d8aa911
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyberpunk-neon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyberpunk-neon/package.nix b/pkgs/by-name/cy/cyberpunk-neon/package.nix
index cbaf538c18f8..61068405a14a 100644
--- a/pkgs/by-name/cy/cyberpunk-neon/package.nix
+++ b/pkgs/by-name/cy/cyberpunk-neon/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "cyberpunk-neon";
-  version = "0-unstable-2024-09-15";
+  version = "0-unstable-2024-11-07";
 
   src = fetchFromGitHub {
     owner = "Roboron3042";
     repo = "Cyberpunk-Neon";
-    rev = "18febaab8aa808889fb08c368e37be4ca79e0cdd";
-    hash = "sha256-YR8au1ukggYsPGecZMkLIf901dbRJSrXVMs2CzaIMBo=";
+    rev = "f036cc70f39caa91b8ff1dab16194a97848ee378";
+    hash = "sha256-PmCzTj9TfFzilO+Sf976hhcBwUq7qyG1+HbwwBD777o=";
   };
 
   outputs = [

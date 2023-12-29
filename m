From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vym: 2.9.0 -> 2.9.22
Date: Fri, 29 Dec 2023 13:23:29 +0000
Message-ID: <277540.patch.9671dc9aea99@nixpkgs.nixlore.dev>
In-Reply-To: <277540@nixpkgs.nixlore.dev>
References: <277540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277540/commits/9671dc9aea99ff7d0991f6735dde2b14bf2846af
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vym/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
index 4d6fd20dd76f..432a662c2f1e 100644
--- a/pkgs/applications/misc/vym/default.nix
+++ b/pkgs/applications/misc/vym/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vym";
-  version = "2.9.0";
+  version = "2.9.22";
 
   src = fetchFromGitHub {
     owner = "insilmaril";
     repo = "vym";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ruT8BGin6CsgsmhQzcCTZoj8NfP43+xmM46Av3W8qZM=";
+    hash = "sha256-zeQYnJsVlHn79qaipk+lhTwSLKDRyUivY6vn5uQYch0=";
   };
 
   outputs = [ "out" "man" ];

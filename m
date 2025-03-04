From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2025-02-04 -> 0-unstable-2025-03-04
Date: Tue, 04 Mar 2025 07:20:26 +0000
Message-ID: <386931.patch.f00ccffc5168@nixpkgs.nixlore.dev>
In-Reply-To: <386931@nixpkgs.nixlore.dev>
References: <386931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386931/commits/f00ccffc51682998a0aadeee9045fe4265869208
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 68449c4518b4..1b0f8de5ccef 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -49,13 +49,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2025-02-04";
+  version = "0-unstable-2025-03-04";
 
   src = fetchFromGitHub {
     owner = "LadybirdWebBrowser";
     repo = "ladybird";
-    rev = "b8537f760d4390120574be1a6a53ea08fbe1b943";
-    hash = "sha256-61Zw1FQFgtaYaRWfwGVwwV5AUrSCSUydXoCYCSe2STE=";
+    rev = "12f5e9c5f87072fb1c54739d8a185e43356b5bd5";
+    hash = "sha256-AvuMJ+udk+Tk5P77WxgX2T0BdbLF4mN/SJPJoEjiWZM=";
   };
 
   postPatch = ''

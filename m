From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-musicfox: 5.2.1 -> 5.3.2
Date: Sat, 12 Dec 2026 13:37:18 +0000
Message-ID: <601351.patch.7ac1c70f9ba3@nixpkgs.nixlore.dev>
In-Reply-To: <601351@nixpkgs.nixlore.dev>
References: <601351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601351/commits/7ac1c70f9ba31cf7fdef953a87e6b4c06c3ecfaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212133718.K1dHZMlwu3E8eyPn911LvsPADsEz8JVfPLx5TdvYaLs@z>

---
 pkgs/by-name/go/go-musicfox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-musicfox/package.nix b/pkgs/by-name/go/go-musicfox/package.nix
index 4553f71392e9..227006f5c8b0 100644
--- a/pkgs/by-name/go/go-musicfox/package.nix
+++ b/pkgs/by-name/go/go-musicfox/package.nix
@@ -11,18 +11,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-musicfox";
-  version = "5.2.1";
+  version = "5.3.2";
 
   src = fetchFromGitHub {
     owner = "go-musicfox";
     repo = "go-musicfox";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YGMHA7IRvReKO8PKlqKsMvWXsjDDq9Ym6WGWiSURORM=";
+    hash = "sha256-84LsnQd9SSXCV9dHJYJ8KutLJLmVi/a2/BkObNDexnw=";
   };
 
   deleteVendor = true;
 
-  vendorHash = "sha256-g7CzKiukHY4DrUKDMinpYmuhGE27g5QFVYgvXyaQsQ4=";
+  vendorHash = "sha256-2rXjhMROXX3HqOvrCZqzSBj+tvBs5Wg+ZLijhoTmloc=";
 
   subPackages = [ "cmd/musicfox.go" ];
 

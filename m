From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexxy: 0-unstable-2024-02-24 -> 0-unstable-2024-02-23
Date: Sun, 09 Jun 2024 00:57:10 +0000
Message-ID: <318394.patch.3f9551fe7db8@nixpkgs.nixlore.dev>
In-Reply-To: <318394@nixpkgs.nixlore.dev>
References: <318394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318394/commits/3f9551fe7db81d09e25bc3c904eec2882173d8e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hexxy/package.nix b/pkgs/by-name/he/hexxy/package.nix
index 18baa6d484f0..ceed202985ed 100644
--- a/pkgs/by-name/he/hexxy/package.nix
+++ b/pkgs/by-name/he/hexxy/package.nix
@@ -6,7 +6,7 @@
 }:
 buildGoModule {
   pname = "hexxy";
-  version = "0-unstable-2024-02-24";
+  version = "0-unstable-2024-02-23";
   src = fetchFromGitHub {
     owner = "sweetbbak";
     repo = "hexxy";

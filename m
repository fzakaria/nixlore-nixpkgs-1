From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-autocomplete: 24.09.04 -> 25.03.19
Date: Wed, 19 Mar 2025 12:52:44 +0000
Message-ID: <391275.patch.629ed6c53701@nixpkgs.nixlore.dev>
In-Reply-To: <391275@nixpkgs.nixlore.dev>
References: <391275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391275/commits/629ed6c53701b816219d732bf2d191c4599be4da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-autocomplete/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-autocomplete/package.nix b/pkgs/by-name/zs/zsh-autocomplete/package.nix
index 286b7174b715..4d14345098b8 100644
--- a/pkgs/by-name/zs/zsh-autocomplete/package.nix
+++ b/pkgs/by-name/zs/zsh-autocomplete/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "zsh-autocomplete";
-  version = "24.09.04";
+  version = "25.03.19";
 
   src = fetchFromGitHub {
     owner = "marlonrichert";
     repo = "zsh-autocomplete";
     rev = version;
-    sha256 = "sha256-o8IQszQ4/PLX1FlUvJpowR2Tev59N8lI20VymZ+Hp4w=";
+    sha256 = "sha256-eb5a5WMQi8arZRZDt4aX1IV+ik6Iee3OxNMCiMnjIx4=";
   };
 
   strictDeps = true;

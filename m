From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_rssh: 1.1.0 -> 1.2.0-rc2
Date: Mon, 02 Sep 2024 15:38:18 +0000
Message-ID: <339035.patch.0eafbb07a5c3@nixpkgs.nixlore.dev>
In-Reply-To: <339035@nixpkgs.nixlore.dev>
References: <339035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339035/commits/0eafbb07a5c30d5b2641ec6f05bc60682cc57b4f
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam_rssh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/pam_rssh/default.nix b/pkgs/os-specific/linux/pam_rssh/default.nix
index 8b4224d6f4df..a67ec6ddedf4 100644
--- a/pkgs/os-specific/linux/pam_rssh/default.nix
+++ b/pkgs/os-specific/linux/pam_rssh/default.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "pam_rssh";
-  version = "1.1.0";
+  version = "1.2.0-rc2";
 
   src = fetchFromGitHub {
     owner = "z4yx";
     repo = "pam_rssh";
     rev = "v${version}";
-    hash = "sha256-SDtMqGy2zhq9jEQVwSEl4EwRp2jgXfTVLrCX7k/kBeU=";
+    hash = "sha256-sXTSICVYSmwr12kRWuhVcag8kY6VAFdCqbe6LtYs4hU=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-gNy1tcHDUOG1XduGAIMapvx5dlq+U1LitUQkccGfb9o=";
+  cargoHash = "sha256-QZ1Cs3TZab9wf8l4Fe95LFZhHB6q1uq7JRzEVUMKQSI=";
 
   postPatch = ''
     substituteInPlace src/auth_keys.rs \

From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-fzf-history-search: 2023-03-08 -> 2024-05-15
Date: Sat, 19 Apr 2025 17:24:32 +0000
Message-ID: <400129.patch.3d383be203f9@nixpkgs.nixlore.dev>
In-Reply-To: <400129@nixpkgs.nixlore.dev>
References: <400129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400129/commits/3d383be203f96900880e0e8006830065adac018c
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-fzf-history-search/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-fzf-history-search/package.nix b/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
index c852da674a9b..4d63a7e0427a 100644
--- a/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
+++ b/pkgs/by-name/zs/zsh-fzf-history-search/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "zsh-fzf-history-search";
-  version = "unstable-2023-03-08";
+  version = "unstable-2024-05-15";
 
   src = fetchFromGitHub {
     owner = "joshskidmore";
     repo = "zsh-fzf-history-search";
-    rev = "d1aae98ccd6ce153c97a5401d79fd36418cd2958";
-    hash = "sha256-4Dp2ehZLO83NhdBOKV0BhYFIvieaZPqiZZZtxsXWRaQ=";
+    rev = "d5a9730b5b4cb0b39959f7f1044f9c52743832ba";
+    hash = "sha256-tQqIlkgIWPEdomofPlmWNEz/oNFA1qasILk4R5RWobY=";
   };
 
   dontConfigure = true;

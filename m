From: "DeftDawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano: update nixSyntaxHighlight
Date: Wed, 25 Jun 2025 16:58:27 +0000
Message-ID: <419972.patch.0a23f9a7675e@nixpkgs.nixlore.dev>
In-Reply-To: <419972@nixpkgs.nixlore.dev>
References: <419972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419972/commits/0a23f9a7675ef7b6187bc6a7175f22adb37fe5fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 971f03a0b9f071fe2dbf61b0db42a4470aa53b98)
---
 pkgs/by-name/na/nano/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
index d0b543fa0a37..e2421d99bae2 100644
--- a/pkgs/by-name/na/nano/package.nix
+++ b/pkgs/by-name/na/nano/package.nix
@@ -24,8 +24,8 @@ let
   nixSyntaxHighlight = fetchFromGitHub {
     owner = "seitz";
     repo = "nanonix";
-    rev = "bf8d898efaa10dce3f7972ff765b58c353b4b4ab";
-    hash = "sha256-1tJV7F+iwMPRV6FgnbTw+5m7vMhgaeXftYkr9GPR4xw=";
+    rev = "5c30e1de6d664d609ff3828a8877fba3e06ca336";
+    hash = "sha256-S9p/g8DZhZ1cZdyFI6eaOxxGAbz+dloFEWdamAHo120=";
   };
 
 in

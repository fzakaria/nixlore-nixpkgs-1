From: "marton csutora" <marton@csutora.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] changed sha256 meta tag to hash
Date: Tue, 13 Feb 2024 22:52:48 +0000
Message-ID: <288686.patch.0bda00d89232@nixpkgs.nixlore.dev>
In-Reply-To: <288686@nixpkgs.nixlore.dev>
References: <288686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288686/commits/0bda00d89232de3dad1c79e2b10bae94e51d32b4
X-GitHub-Login: csutora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/tools/networking/dnsproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dnsproxy/default.nix b/pkgs/tools/networking/dnsproxy/default.nix
index bc520d485ae9..e90c0e37279d 100644
--- a/pkgs/tools/networking/dnsproxy/default.nix
+++ b/pkgs/tools/networking/dnsproxy/default.nix
@@ -8,7 +8,7 @@ buildGoModule rec {
     owner = "AdguardTeam";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-TE33gwEfOLWa32lHM7gWsrtUsVX0B5pWtxMfyD36AyQ=";
+    hash = "sha256-TE33gwEfOLWa32lHM7gWsrtUsVX0B5pWtxMfyD36AyQ=";
   };
 
   vendorHash = null;

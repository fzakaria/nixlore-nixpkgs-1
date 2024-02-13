From: "marton csutora" <marton@csutora.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] changed repo meta tag from pname to "dnsproxy"
Date: Tue, 13 Feb 2024 22:52:49 +0000
Message-ID: <288686.patch.1c7ec861d1de@nixpkgs.nixlore.dev>
In-Reply-To: <288686@nixpkgs.nixlore.dev>
References: <288686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288686/commits/1c7ec861d1de3630e9ff6cb60769308c306e4a45
X-GitHub-Login: csutora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/tools/networking/dnsproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dnsproxy/default.nix b/pkgs/tools/networking/dnsproxy/default.nix
index e90c0e37279d..b801c62ab48a 100644
--- a/pkgs/tools/networking/dnsproxy/default.nix
+++ b/pkgs/tools/networking/dnsproxy/default.nix
@@ -6,7 +6,7 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "AdguardTeam";
-    repo = pname;
+    repo = "dnsproxy";
     rev = "v${version}";
     hash = "sha256-TE33gwEfOLWa32lHM7gWsrtUsVX0B5pWtxMfyD36AyQ=";
   };

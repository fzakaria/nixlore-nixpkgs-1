From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ddnet: add Scrumplex to maintainers
Date: Tue, 25 Feb 2025 14:13:32 +0000
Message-ID: <385026.patch.8c8fa169510b@nixpkgs.nixlore.dev>
In-Reply-To: <385026@nixpkgs.nixlore.dev>
References: <385026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385026/commits/8c8fa169510b13cde0f589d65f973afa68937810
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/games/ddnet/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 106284474d04..444991064d42 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -128,9 +128,10 @@ stdenv.mkDerivation rec {
     homepage = "https://ddnet.org";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      sirseruju
       lom
       ncfavier
+      Scrumplex
+      sirseruju
     ];
     mainProgram = "DDNet";
   };

From: "xd50more" <xd50more@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add svg support for icons
Date: Thu, 05 Sep 2024 15:17:30 +0000
Message-ID: <339827.patch.7e8d637de62f@nixpkgs.nixlore.dev>
In-Reply-To: <339827@nixpkgs.nixlore.dev>
References: <339827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339827/commits/7e8d637de62f97f4de66ece31640183a5cfc29d4
X-GitHub-Login: xd50more
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for normal icon funcitonality
---
 pkgs/kde/gear/dolphin/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/dolphin/default.nix b/pkgs/kde/gear/dolphin/default.nix
index eb70e9c9d086..8b5147416d37 100644
--- a/pkgs/kde/gear/dolphin/default.nix
+++ b/pkgs/kde/gear/dolphin/default.nix
@@ -1,4 +1,9 @@
-{mkKdeDerivation}:
+{
+  mkKdeDerivation,
+  qtsvg
+}:
 mkKdeDerivation {
   pname = "dolphin";
+  
+  extraBuildInputs = [qtsvg];
 }

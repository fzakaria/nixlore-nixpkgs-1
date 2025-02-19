From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-offline: 1.8.5 -> 1.8.6
Date: Wed, 19 Feb 2025 19:16:16 +0000
Message-ID: <383460.patch.763115c819a1@nixpkgs.nixlore.dev>
In-Reply-To: <383460@nixpkgs.nixlore.dev>
References: <383460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383460/commits/763115c819a1a8c40766fe7f96ceda72ac0a7a1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt-offline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apt-offline/package.nix b/pkgs/by-name/ap/apt-offline/package.nix
index e6826e1740d8..f132c29b4c88 100644
--- a/pkgs/by-name/ap/apt-offline/package.nix
+++ b/pkgs/by-name/ap/apt-offline/package.nix
@@ -8,13 +8,13 @@
 
 let
   pname = "apt-offline";
-  version = "1.8.5";
+  version = "1.8.6";
 
   src = fetchFromGitHub {
     owner = "rickysarraf";
     repo = "apt-offline";
-    rev = "v${version}";
-    hash = "sha256-KkJwQ9EpOSJK9PaM747l6Gqp8Z8SWvuo3TJ+Ry6d0l4=";
+    tag = "v${version}";
+    hash = "sha256-PnU8vbEY+EpEv8D6Ap/iJqfwOWxpNytT+XDFCFD8XqU=";
   };
 in
 python3Packages.buildPythonApplication {

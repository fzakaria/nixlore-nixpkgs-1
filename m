From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] archi: removed unnecessary input
Date: Tue, 31 Oct 2023 00:09:10 +0000
Message-ID: <264480.patch.00d475e53c98@nixpkgs.nixlore.dev>
In-Reply-To: <264480@nixpkgs.nixlore.dev>
References: <264480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264480/commits/00d475e53c981fdd4ccad6947333f48cdf8c2560
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/archi/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index 525c34e9a051..793e06fb3d05 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -7,7 +7,6 @@
 , webkitgtk
 , wrapGAppsHook
 , _7zz
-, archi
 , nixosTests
 }:
 

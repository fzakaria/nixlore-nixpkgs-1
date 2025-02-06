From: "e2r2fx" <61915524+e2r2fx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update expressvpndFHS wrapper pname
Date: Thu, 06 Feb 2025 22:52:13 +0000
Message-ID: <379943.patch.0d176e3ca686@nixpkgs.nixlore.dev>
In-Reply-To: <379943@nixpkgs.nixlore.dev>
References: <379943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379943/commits/0d176e3ca686e779f4929a44b55fe556d83689f5
X-GitHub-Login: e2r2fx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expressvpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
index 3c21e898ee7e..d690ea470b9b 100644
--- a/pkgs/by-name/ex/expressvpn/package.nix
+++ b/pkgs/by-name/ex/expressvpn/package.nix
@@ -49,8 +49,8 @@ let
   };
 
   expressvpndFHS = buildFHSEnv {
-    # Setting the name makes the wrapper executable available as $out/bin/expressvpnd
-    name = "expressvpnd";
+    inherit version;
+    pname = "expressvpnd";
 
     # When connected, it directly creates/deletes resolv.conf to change the DNS entries.
     # Since it's running in an FHS environment, it has no effect on actual resolv.conf.

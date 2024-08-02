From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: import tests in wrapper
Date: Fri, 02 Aug 2024 20:33:42 +0000
Message-ID: <331848.patch.ad96650f80a2@nixpkgs.nixlore.dev>
In-Reply-To: <331848@nixpkgs.nixlore.dev>
References: <331848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331848/commits/ad96650f80a2acd58d94d3aa2188358a90fea924
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/matrix-synapse/wrapper.nix b/pkgs/servers/matrix-synapse/wrapper.nix
index 55d280e0ec65..a0b44e683a7e 100644
--- a/pkgs/servers/matrix-synapse/wrapper.nix
+++ b/pkgs/servers/matrix-synapse/wrapper.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     unwrapped = matrix-synapse-unwrapped;
 
     # for backward compatibility
-    inherit (matrix-synapse-unwrapped) plugins tools;
+    inherit (matrix-synapse-unwrapped) plugins tests tools;
   };
 
   # Carry the maintainer, licenses, and various useful information.

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdwarf-lite: 0.12.0 -> 2.0.0
Date: Tue, 03 Jun 2025 02:19:18 +0000
Message-ID: <413451.patch.7984b72d17bf@nixpkgs.nixlore.dev>
In-Reply-To: <413451@nixpkgs.nixlore.dev>
References: <413451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413451/commits/7984b72d17bf5a0001402c85c2678df488fef54a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdwarf-lite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdwarf-lite/package.nix b/pkgs/by-name/li/libdwarf-lite/package.nix
index 7091ac3f9730..2b34423746e5 100644
--- a/pkgs/by-name/li/libdwarf-lite/package.nix
+++ b/pkgs/by-name/li/libdwarf-lite/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdwarf-lite";
-  version = "0.12.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "jeremy-rifkin";
     repo = "libdwarf-lite";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/E0aUVEhEy1v4wm2/t5wLck93Xb/RrKMIwqFYpi6BLA=";
+    hash = "sha256-rP46SFw6mvwuX6aE64F86nF6fn+8CzZdCZIL8AmsZcI=";
   };
 
   outputs = [

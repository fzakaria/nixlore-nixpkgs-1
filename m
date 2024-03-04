From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scion: add matthewcroughan as maintainer
Date: Mon, 04 Mar 2024 17:18:29 +0000
Message-ID: <293297.patch.758796998a4d@nixpkgs.nixlore.dev>
In-Reply-To: <293297@nixpkgs.nixlore.dev>
References: <293297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293297/commits/758796998a4d0daea41681eda3eae87dbe4ffe4a
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scion/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index 52aae8f5cf62..100fe1746c70 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -48,6 +48,6 @@ buildGoModule {
     homepage = "https://scion-architecture.net/";
     platforms = platforms.unix;
     license = licenses.asl20;
-    maintainers = with maintainers; [ sarcasticadmin ];
+    maintainers = with maintainers; [ sarcasticadmin matthewcroughan ];
   };
 }

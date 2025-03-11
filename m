From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] databricks-cli: add taranarmo as maintainer
Date: Tue, 11 Mar 2025 10:47:08 +0000
Message-ID: <388951.patch.a1854c77d365@nixpkgs.nixlore.dev>
In-Reply-To: <388951@nixpkgs.nixlore.dev>
References: <388951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388951/commits/a1854c77d36583f56b5bae63e6baae3cbf18f8f9
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 6f2a8937ad13..a31d005657d0 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -66,6 +66,7 @@ buildGoModule rec {
     license = licenses.databricks;
     maintainers = with maintainers; [
       kfollesdal
+      taranarmo
     ];
   };
 }

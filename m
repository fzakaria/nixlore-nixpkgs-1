From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osquery: add myself to the maintainers
Date: Sun, 09 Mar 2025 11:04:44 +0000
Message-ID: <388410.patch.27c0b8180ba2@nixpkgs.nixlore.dev>
In-Reply-To: <388410@nixpkgs.nixlore.dev>
References: <388410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388410/commits/27c0b8180ba25ee5e4ec7d0a087bca40b103230a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/osquery/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
index bf7f2e802fe1..bdc8070d0c3f 100644
--- a/pkgs/tools/system/osquery/default.nix
+++ b/pkgs/tools/system/osquery/default.nix
@@ -105,6 +105,7 @@ stdenvNoCC.mkDerivation rec {
       znewman01
       lewo
       squalus
+      lesuisse
     ];
   };
 }

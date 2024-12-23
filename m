From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makejinja: add meta.changelog
Date: Mon, 23 Dec 2024 22:33:45 +0000
Message-ID: <367762.patch.2fe93ae27c5a@nixpkgs.nixlore.dev>
In-Reply-To: <367762@nixpkgs.nixlore.dev>
References: <367762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367762/commits/2fe93ae27c5a7629a4f8e424da0dbc780f083ed5
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makejinja/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/makejinja/package.nix b/pkgs/by-name/ma/makejinja/package.nix
index 7da8d046afa0..cd46437806c7 100644
--- a/pkgs/by-name/ma/makejinja/package.nix
+++ b/pkgs/by-name/ma/makejinja/package.nix
@@ -46,5 +46,6 @@ python3Packages.buildPythonApplication rec {
       mirkolenz
     ];
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    changelog = "https://github.com/mirkolenz/makejinja/blob/${src.tag}/CHANGELOG.md";
   };
 }

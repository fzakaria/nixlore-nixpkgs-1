From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/kl/klocalizer/package.nix
Date: Fri, 05 Jan 2024 17:42:56 +0000
Message-ID: <278970.patch.5fd3c977f8e3@nixpkgs.nixlore.dev>
In-Reply-To: <278970@nixpkgs.nixlore.dev>
References: <278970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278970/commits/5fd3c977f8e38b41e3bf6a270db3fddbe1959a51
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/kl/klocalizer/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/kl/klocalizer/package.nix b/pkgs/by-name/kl/klocalizer/package.nix
index 12421a6f524f..5f0515899ede 100644
--- a/pkgs/by-name/kl/klocalizer/package.nix
+++ b/pkgs/by-name/kl/klocalizer/package.nix
@@ -14,7 +14,6 @@ python3Packages.buildPythonPackage {
   src = fetchFromGitHub {
     owner = "paulgazz";
     repo = "kmax";
-    inherit version;
     rev = "v${version}";
     hash = "sha256-fNs/i8kjc3P6XvX5lvSvNLfhoetr0plNVG+KcRD/Otc=";
   };

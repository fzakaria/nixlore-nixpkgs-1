From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-mail-webadmin: top-level alias for hydra build
Date: Mon, 17 Feb 2025 18:44:17 +0000
Message-ID: <382890.patch.3940924116ea@nixpkgs.nixlore.dev>
In-Reply-To: <382890@nixpkgs.nixlore.dev>
References: <382890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382890/commits/3940924116ea32ded3d99caaea56a80c0417dc4d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit edaf97fe9bec59dec8d2e00c793ef44afb8e7504)
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9e14724b4ae..998e4e8c5d0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12255,6 +12255,8 @@ with pkgs;
 
   showoff = callPackage ../servers/http/showoff { };
 
+  stalwart-mail-webadmin = stalwart-mail.webadmin;
+
   ruby-zoom = callPackage ../tools/text/ruby-zoom { };
 
   inherit (callPackages ../servers/monitoring/sensu-go { })

From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sta: enable strictDeps
Date: Mon, 12 May 2025 03:23:11 +0000
Message-ID: <406336.patch.75b2e3a6543d@nixpkgs.nixlore.dev>
In-Reply-To: <406336@nixpkgs.nixlore.dev>
References: <406336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406336/commits/75b2e3a6543da8742b1d9168c8f897c4bfb25630
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit baf6ebeba5f60942d667662e7f481638fc390fac)
---
 pkgs/by-name/st/sta/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/sta/package.nix b/pkgs/by-name/st/sta/package.nix
index b0b00a3d4e64..a24b87d9ff7d 100644
--- a/pkgs/by-name/st/sta/package.nix
+++ b/pkgs/by-name/st/sta/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation {
     sha256 = "sha256-AiygCfBze7J1Emy6mc27Dim34eLR7VId9wodUZapIL4=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [ autoreconfHook ];
 
   doCheck = true;

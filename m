From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] marked license as non-free
Date: Fri, 27 Jun 2025 12:30:15 +0000
Message-ID: <420514.patch.27ec9fc687d7@nixpkgs.nixlore.dev>
In-Reply-To: <420514@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514/commits/27ec9fc687d7520a331acdb1fc4bacfe1954f157
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorpotential/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tensorpotential/default.nix b/pkgs/development/python-modules/tensorpotential/default.nix
index a907cb08485c..867dca4db3ef 100644
--- a/pkgs/development/python-modules/tensorpotential/default.nix
+++ b/pkgs/development/python-modules/tensorpotential/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
     license = {
       fullName = "Academic Software License";
       url = "https://github.com/ACEsuit/ACE.jl/blob/main/ASL.md";
+      free = false;
     };
     maintainers = with lib.maintainers; [ sh4k0 ];
   };

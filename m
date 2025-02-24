From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/nc/ncpamixer/package.nix
Date: Mon, 24 Feb 2025 00:51:57 +0000
Message-ID: <384644.patch.f9ba96caa436@nixpkgs.nixlore.dev>
In-Reply-To: <384644@nixpkgs.nixlore.dev>
References: <384644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384644/commits/f9ba96caa436fa4360d3665c4ad1b1ed18c63ed3
X-GitHub-Login: kaiju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncpamixer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncpamixer/package.nix b/pkgs/by-name/nc/ncpamixer/package.nix
index 6ae640bbd48a..e8977c63757a 100644
--- a/pkgs/by-name/nc/ncpamixer/package.nix
+++ b/pkgs/by-name/nc/ncpamixer/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "fulhax";
     repo = "ncpamixer";
     tag = version;
-    sha256 = "sha256-uafjAaXtn97NNmRPxeHmbAaMeHIR/nrQKsTqDX5NRGU=";
+    hash = "sha256-uafjAaXtn97NNmRPxeHmbAaMeHIR/nrQKsTqDX5NRGU=";
   };
 
   patches = [

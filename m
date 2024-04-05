From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] go-migrate: fix vendorHash for go1.22
Date: Fri, 05 Apr 2024 21:12:00 +0000
Message-ID: <301928.patch.61b8561d6d5a@nixpkgs.nixlore.dev>
In-Reply-To: <301928@nixpkgs.nixlore.dev>
References: <301928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301928/commits/61b8561d6d5a519f634ddc0fc7cd3e2e373faf18
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-migrate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-migrate/default.nix b/pkgs/development/tools/go-migrate/default.nix
index da20ec45c20b..7044262373de 100644
--- a/pkgs/development/tools/go-migrate/default.nix
+++ b/pkgs/development/tools/go-migrate/default.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
   };
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-3otiRbswhENs/YvKKr+ZeodLWtK7fhCjEtlMDlkLOlY=";
+  vendorHash = "sha256-q8wShIcVHZtpnhvZfsxiI5FLq0xneA8IBMDWd/vpz/0=";
 
   subPackages = [ "cmd/migrate" ];
 

From: "Kevin van Zonneveld" <vanzonneveld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add @kvz and @Acconut as maintainers of tusd
Date: Tue, 13 May 2025 08:14:20 +0000
Message-ID: <406699.patch.3237c2e03d9a@nixpkgs.nixlore.dev>
In-Reply-To: <406699@nixpkgs.nixlore.dev>
References: <406699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406699/commits/3237c2e03d9a63979e075a9584995af1e28a08a6
X-GitHub-Login: kvz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tusd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tu/tusd/package.nix b/pkgs/by-name/tu/tusd/package.nix
index 387352e4f553..5cc36513d403 100644
--- a/pkgs/by-name/tu/tusd/package.nix
+++ b/pkgs/by-name/tu/tusd/package.nix
@@ -33,6 +33,8 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       nh2
       kalbasit
+      kvz
+      Acconut
     ];
   };
 }

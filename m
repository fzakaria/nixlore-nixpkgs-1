From: "krovuxdev" <62192487+krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add krovuxdev
Date: Sat, 19 Apr 2025 03:28:30 +0000
Message-ID: <399938.patch.5187ecc76d79@nixpkgs.nixlore.dev>
In-Reply-To: <399938@nixpkgs.nixlore.dev>
References: <399938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399938/commits/5187ecc76d79495b0ee8657c6b64616815b6d61b
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ouch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
index 8cfa783c001d..9044782ea4d4 100644
--- a/pkgs/by-name/ou/ouch/package.nix
+++ b/pkgs/by-name/ou/ouch/package.nix
@@ -61,6 +61,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [
       figsoda
       psibi
+      krovuxdev
     ];
     mainProgram = "ouch";
   };

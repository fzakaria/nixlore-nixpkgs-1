From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] nmapsi4: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:59 +0000
Message-ID: <346488.patch.d6f1a4461042@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/d6f1a44610426d34ae1baf5cb10e696c7c9c11de
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmapsi4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nm/nmapsi4/package.nix b/pkgs/by-name/nm/nmapsi4/package.nix
index 1b4e25912e4d..682e7f1f2d12 100644
--- a/pkgs/by-name/nm/nmapsi4/package.nix
+++ b/pkgs/by-name/nm/nmapsi4/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Qt frontend for nmap";
     mainProgram = "nmapsi4";
+    changelog = "https://github.com/nmapsi4/nmapsi4/releases/tag/${src.rev}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ peterhoeg ];
     inherit (src.meta) homepage;

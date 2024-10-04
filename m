From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] zydis: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:07 +0000
Message-ID: <346488.patch.f3d9554359d4@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/f3d9554359d4625b345253068171c65abdb4783b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zy/zydis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zy/zydis/package.nix b/pkgs/by-name/zy/zydis/package.nix
index 16379f63c9b2..610989ce9f2e 100644
--- a/pkgs/by-name/zy/zydis/package.nix
+++ b/pkgs/by-name/zy/zydis/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://zydis.re/";
+    changelog = "https://github.com/zyantific/zydis/releases/tag/v${version}";
     description = "Fast and lightweight x86/x86-64 disassembler library";
     license = licenses.mit;
     maintainers = with maintainers; [ jbcrail AndersonTorres athre0z ];

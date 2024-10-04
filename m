From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] bitcd: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:21 +0000
Message-ID: <346488.patch.7f0694e707e8@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/7f0694e707e8441133f27b5ca691d174f659a571
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/btcd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/btcd/default.nix b/pkgs/applications/blockchains/btcd/default.nix
index 75b14613b8ae..aeda8019c10d 100644
--- a/pkgs/applications/blockchains/btcd/default.nix
+++ b/pkgs/applications/blockchains/btcd/default.nix
@@ -25,6 +25,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Alternative full node bitcoin implementation written in Go (golang)";
     homepage = "https://github.com/btcsuite/btcd";
+    changelog = "https://github.com/btcsuite/btcd/releases/tag/v${version}";
     license = licenses.isc;
     maintainers = with maintainers; [ _0xB10C ];
   };

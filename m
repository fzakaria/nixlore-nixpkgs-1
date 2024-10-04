From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] atomic-swap: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:16 +0000
Message-ID: <346488.patch.3b144a57f6f4@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/3b144a57f6f46da4007e33fa8fd9374fb12b8632
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/atomic-swap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/atomic-swap/default.nix b/pkgs/applications/blockchains/atomic-swap/default.nix
index a2e2e9efbffb..f652f74be27f 100644
--- a/pkgs/applications/blockchains/atomic-swap/default.nix
+++ b/pkgs/applications/blockchains/atomic-swap/default.nix
@@ -35,6 +35,7 @@ buildGoModule {
 
   meta = with lib; {
     homepage = "https://github.com/AthanorLabs/atomic-swap";
+    changelog = "https://github.com/AthanorLabs/atomic-swap/releases/tag/v${version}";
     description = "ETH-XMR atomic swap implementation";
     license = with licenses; [ lgpl3Only ];
     maintainers = with maintainers; [ happysalada lord-valen ];

From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] bisq: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:18 +0000
Message-ID: <346488.patch.271a4e705cd1@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/271a4e705cd10a9cd1837ee1292dfeb5492f48b5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bisq-desktop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
index 097acda8e8e9..e7e5f0f5a2c4 100644
--- a/pkgs/applications/blockchains/bisq-desktop/default.nix
+++ b/pkgs/applications/blockchains/bisq-desktop/default.nix
@@ -117,6 +117,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Decentralized bitcoin exchange network";
     homepage = "https://bisq.network";
+    changelog = "https://github.com/bisq-network/bisq/releases/tag/v${version}";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.mit;
     maintainers = with maintainers; [ juaningan emmanuelrosa ];

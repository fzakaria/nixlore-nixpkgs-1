From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] aperture: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:15 +0000
Message-ID: <346488.patch.fa74923f8f91@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/fa74923f8f91167e541710e2b87554faeded961b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/aperture/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/aperture/default.nix b/pkgs/applications/blockchains/aperture/default.nix
index 90591889df5d..043b0311cca8 100644
--- a/pkgs/applications/blockchains/aperture/default.nix
+++ b/pkgs/applications/blockchains/aperture/default.nix
@@ -21,6 +21,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "L402 (Lightning HTTP 402) Reverse Proxy";
     homepage = "https://github.com/lightninglabs/aperture";
+    changelog = "https://github.com/lightninglabs/aperture/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ sputn1ck HannahMR ];
     mainProgram = "aperture";

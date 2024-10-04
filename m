From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] bitcoin-abc: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:19 +0000
Message-ID: <346488.patch.a6a649780536@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/a6a6497805364d567d95b0d6e93b50a598c84378
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bitcoin-abc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/bitcoin-abc/default.nix b/pkgs/applications/blockchains/bitcoin-abc/default.nix
index 75c782a7f45e..8ae8a998b76c 100644
--- a/pkgs/applications/blockchains/bitcoin-abc/default.nix
+++ b/pkgs/applications/blockchains/bitcoin-abc/default.nix
@@ -79,6 +79,7 @@ mkDerivation rec {
       Bitcoin ABC is a fork of the Bitcoin Core software project.
     '';
     homepage = "https://bitcoinabc.org/";
+    changelog = "https://www.bitcoinabc.org/doc/release-notes/release-notes-${version}.html";
     maintainers = with maintainers; [ lassulus ];
     license = licenses.mit;
     broken = stdenv.hostPlatform.isDarwin;

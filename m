From: "Milo Moisson" <milomoisson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry: fix inline code blocks to render correctly
Date: Mon, 01 Apr 2024 09:39:34 +0000
Message-ID: <300650.patch.f1871f2d81a3@nixpkgs.nixlore.dev>
In-Reply-To: <300650@nixpkgs.nixlore.dev>
References: <300650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300650/commits/f1871f2d81a3b9ffd9d7d402baf891546cda15d9
X-GitHub-Login: mrnossiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 61002917eb0d..10984e489fd4 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -103,7 +103,7 @@ let
           platforms.all;
         longDescription = ''
           Pinentry provides a console and (optional) GTK and Qt GUIs allowing users
-          to enter a passphrase when `gpg' or `gpg2' is run and needs it.
+          to enter a passphrase when `gpg` or `gpg2` is run and needs it.
         '';
         maintainers = with maintainers; [ fpletz ];
         mainProgram = "pinentry";

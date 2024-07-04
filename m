From: "jacekpoz" <jacekpoz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki-bin: inherit `mainProgram` from anki
Date: Thu, 04 Jul 2024 23:04:26 +0000
Message-ID: <324695.patch.a2227a08de82@nixpkgs.nixlore.dev>
In-Reply-To: <324695@nixpkgs.nixlore.dev>
References: <324695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324695/commits/a2227a08de8285841b5279f4f6b8f716a25bff08
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index 8e94fc35f381..a75cc801257e 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -59,6 +59,7 @@ let
       license
       homepage
       description
+      mainProgram
       longDescription
       ;
     platforms = [

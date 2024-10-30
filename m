From: "michaelBelsanti" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpris-scrobbler: added mainProgram
Date: Wed, 30 Oct 2024 18:02:09 +0000
Message-ID: <352430.patch.d219a4877ef1@nixpkgs.nixlore.dev>
In-Reply-To: <352430@nixpkgs.nixlore.dev>
References: <352430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352430/commits/d219a4877ef1491d12c4a0052ccfd45d0c632403
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/mpris-scrobbler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/mpris-scrobbler/default.nix b/pkgs/tools/audio/mpris-scrobbler/default.nix
index 4628ad4910d1..749a90336ae4 100644
--- a/pkgs/tools/audio/mpris-scrobbler/default.nix
+++ b/pkgs/tools/audio/mpris-scrobbler/default.nix
@@ -75,5 +75,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ emantor ];
     platforms = platforms.unix;
+    mainProgram = "mpris-scrobbler";
   };
 }

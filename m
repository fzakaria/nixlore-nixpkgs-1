From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rxvt-unicode: set `meta.mainProgram` to "urxvt"
Date: Thu, 10 Apr 2025 16:16:05 +0000
Message-ID: <397723.patch.7fa376368341@nixpkgs.nixlore.dev>
In-Reply-To: <397723@nixpkgs.nixlore.dev>
References: <397723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397723/commits/7fa37636834199172eaa342959b14ad8fd57e813
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/rxvt-unicode/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index e380fe052d26..ee3b038e7970 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -164,5 +164,6 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ rnhmjoj ];
     platforms = platforms.unix;
     license = licenses.gpl3;
+    mainProgram = "urxvt";
   };
 }

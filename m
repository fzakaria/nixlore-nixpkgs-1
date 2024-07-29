From: "Marin Kitagawa" <49131888+Marin-Kitagawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Waveterm: init at v0.7.6
Date: Mon, 29 Jul 2024 18:53:05 +0000
Message-ID: <330918.patch.25f5c0fe2f2d@nixpkgs.nixlore.dev>
In-Reply-To: <330918@nixpkgs.nixlore.dev>
References: <330918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330918/commits/25f5c0fe2f2d6ed9464dc917ea0d070f3bb6f05a
X-GitHub-Login: Marin-Kitagawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index b4b4d9626489..87f229ab3d2f 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -91,8 +91,8 @@ let
 
     installPhase = ''
       runHook preInstall
-      mkdir -p $out/Applications/Waveterm.app
-      cp -R . $out/Applications/Waveterm.app
+      mkdir -p $out/Applications/Wave.app
+      cp -R . $out/Applications/Wave.app
       runHook postInstall
     '';
   };

From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vapoursynth: Add maintainer snaki
Date: Sun, 04 Aug 2024 09:49:40 +0000
Message-ID: <332199.patch.59545101df03@nixpkgs.nixlore.dev>
In-Reply-To: <332199@nixpkgs.nixlore.dev>
References: <332199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332199/commits/59545101df03f56bf899591d3488fdf58da7196b
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/va/vapoursynth/package.nix b/pkgs/by-name/va/vapoursynth/package.nix
index bd67cb4485cc..278cf1e56778 100644
--- a/pkgs/by-name/va/vapoursynth/package.nix
+++ b/pkgs/by-name/va/vapoursynth/package.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       rnhmjoj
       sbruder
+      snaki
     ];
     mainProgram = "vspipe";
   };

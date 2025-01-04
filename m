From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] wezterm: add thiagokokada as maintainer
Date: Sat, 04 Jan 2025 12:00:27 +0000
Message-ID: <370838.patch.c9e86768c1ea@nixpkgs.nixlore.dev>
In-Reply-To: <370838@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838/commits/c9e86768c1ea25392127523887653d01c0b30852
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index d4f3af0c5846..569beaa62bef 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -154,8 +154,9 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     mainProgram = "wezterm";
     maintainers = with maintainers; [
-      SuperSandro2000
       mimame
+      SuperSandro2000
+      thiagokokada
     ];
   };
 }

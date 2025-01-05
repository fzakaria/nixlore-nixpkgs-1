From: "Dennis Schridde" <63082+devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] senpai: update homepage
Date: Sun, 05 Jan 2025 16:03:44 +0000
Message-ID: <371167.patch.cc6354069e26@nixpkgs.nixlore.dev>
In-Reply-To: <371167@nixpkgs.nixlore.dev>
References: <371167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371167/commits/cc6354069e2618137f98279743f33a0a53f4c791
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/senpai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/senpai/package.nix b/pkgs/by-name/se/senpai/package.nix
index d11d21315d20..f85eef1eaa70 100644
--- a/pkgs/by-name/se/senpai/package.nix
+++ b/pkgs/by-name/se/senpai/package.nix
@@ -42,7 +42,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Your everyday IRC student";
     mainProgram = "senpai";
-    homepage = "https://sr.ht/~taiite/senpai/";
+    homepage = "https://sr.ht/~delthas/senpai/";
     changelog = "https://git.sr.ht/~delthas/senpai/refs/v${version}";
     license = licenses.isc;
     maintainers = with maintainers; [ malte-v ];

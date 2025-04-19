From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goldendict-ng: add linsui to maintainer
Date: Sat, 19 Apr 2025 08:30:45 +0000
Message-ID: <399998.patch.9fedc2b638cf@nixpkgs.nixlore.dev>
In-Reply-To: <399998@nixpkgs.nixlore.dev>
References: <399998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399998/commits/9fedc2b638cffc43502f3355729fa393fbd922d7
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/goldendict-ng/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
index f913cf4000bd..b99886f953fc 100644
--- a/pkgs/applications/misc/goldendict-ng/default.nix
+++ b/pkgs/applications/misc/goldendict-ng/default.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       slbtty
       michojel
+      linsui
     ];
     license = licenses.gpl3Plus;
   };

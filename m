From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] linux-manual: define meta.platforms
Date: Mon, 10 Feb 2025 19:29:31 +0000
Message-ID: <380978.patch.9b19af176f07@nixpkgs.nixlore.dev>
In-Reply-To: <380978@nixpkgs.nixlore.dev>
References: <380978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380978/commits/9b19af176f07cec7089937a3419889fbae8eb4ac
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-manual/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index bd3b56122682..d6e112693eb4 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -41,5 +41,6 @@ stdenv.mkDerivation {
     description = "Linux kernel API manual pages";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ mvs ];
+    platforms = lib.platforms.linux;
   };
 }

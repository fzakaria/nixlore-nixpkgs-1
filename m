From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] where-is-my-sddm-theme: add `meta.platforms`
Date: Tue, 09 Apr 2024 02:49:17 +0000
Message-ID: <302724.patch.0bd01ec0bf19@nixpkgs.nixlore.dev>
In-Reply-To: <302724@nixpkgs.nixlore.dev>
References: <302724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302724/commits/0bd01ec0bf1916eff160c3467a3eb2069039ac3e
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/where-is-my-sddm-theme/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
index 382f2bf25436..6026a107f70b 100644
--- a/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
+++ b/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix
@@ -75,6 +75,7 @@ stdenvNoCC.mkDerivation rec {
     description = "The most minimalistic SDDM theme among all themes";
     homepage = "https://github.com/stepanzubkov/where-is-my-sddm-theme";
     license = licenses.mit;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ name-snrl ];
   };
 }

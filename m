From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tt-rss: Add gileri as maintainer
Date: Sat, 16 Nov 2024 22:50:56 +0000
Message-ID: <356592.patch.7baea176a1a5@nixpkgs.nixlore.dev>
In-Reply-To: <356592@nixpkgs.nixlore.dev>
References: <356592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356592/commits/7baea176a1a51aff0b3635850784fa4f7263e814
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
index 2534e483dae3..b1b0c1d68527 100644
--- a/pkgs/servers/tt-rss/default.nix
+++ b/pkgs/servers/tt-rss/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     homepage = "https://tt-rss.org";
     maintainers = with maintainers; [
+      gileri
       globin
       zohl
     ];

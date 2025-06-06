From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] asio: add aleksana to maintainers
Date: Fri, 06 Jun 2025 09:54:11 +0000
Message-ID: <414478.patch.61ff7d362ef2@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/61ff7d362ef2bec1e6aa6e34bbb1c6472e3a06f9
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/as/asio/package.nix b/pkgs/by-name/as/asio/package.nix
index f328abc6690f..01b982933956 100644
--- a/pkgs/by-name/as/asio/package.nix
+++ b/pkgs/by-name/as/asio/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://think-async.com/Asio";
     description = "Cross-platform C++ library for network and low-level I/O programming";
     license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ aleksana ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "asio" ];
   };

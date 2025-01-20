From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] eb-garamond: add bengsparks as maintainer
Date: Mon, 20 Jan 2025 12:22:52 +0000
Message-ID: <375307.patch.e031d66483bb@nixpkgs.nixlore.dev>
In-Reply-To: <375307@nixpkgs.nixlore.dev>
References: <375307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375307/commits/e031d66483bb18e39ccd353a0c2160cec9028d02
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eb/eb-garamond/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
index ef42a95fd906..e2417fd380b7 100644
--- a/pkgs/by-name/eb/eb-garamond/package.nix
+++ b/pkgs/by-name/eb/eb-garamond/package.nix
@@ -46,6 +46,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "http://www.georgduffner.at/ebgaramond/";
     description = "Digitization of the Garamond shown on the Egenolff-Berner specimen";
     maintainers = with maintainers; [
+      bengsparks
       relrod
       rycee
     ];

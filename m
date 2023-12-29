From: "Sebastian Gabriel Trzpiot" <dev@trzpiot.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bruno: remove period at the end of the description
Date: Fri, 29 Dec 2023 11:56:40 +0000
Message-ID: <277522.patch.4ba96139484d@nixpkgs.nixlore.dev>
In-Reply-To: <277522@nixpkgs.nixlore.dev>
References: <277522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277522/commits/4ba96139484d09808077778257392b4de8a8489f
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index c7e4a8a59062..48de30c9260a 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
-    description = "Open-source IDE For exploring and testing APIs.";
+    description = "Open-source IDE For exploring and testing APIs";
     homepage = "https://www.usebruno.com";
     license = licenses.mit;
     maintainers = with maintainers; [ water-sucks lucasew kashw2 ];

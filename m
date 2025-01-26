From: "Brenton Simpson" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add changelog
Date: Sun, 26 Jan 2025 02:30:16 +0000
Message-ID: <376871.patch.50c446cf2dfd@nixpkgs.nixlore.dev>
In-Reply-To: <376871@nixpkgs.nixlore.dev>
References: <376871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376871/commits/50c446cf2dfd374bcba38809bcefad25adef0366
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
---
 pkgs/by-name/on/onyx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
index 489c340f812c..20409cf97d94 100644
--- a/pkgs/by-name/on/onyx/package.nix
+++ b/pkgs/by-name/on/onyx/package.nix
@@ -24,6 +24,7 @@ appimageTools.wrapType2 {
   meta = with lib; {
     description = "Convert songs between Clone Hero, Rock Band, and Guitar Hero";
     homepage = "https://github.com/mtolly/onyx";
+    changelog = "https://github.com/mtolly/onyx/releases/tag/${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ appsforartists ];
     platforms = [ "x86_64-linux" ];

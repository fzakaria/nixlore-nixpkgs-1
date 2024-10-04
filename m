From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] labctl: add meta.changelog
Date: Fri, 04 Oct 2024 18:25:00 +0000
Message-ID: <346488.patch.919e3b160a0f@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/919e3b160a0f599e38f24ec790bd6e649917a03c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labctl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/labctl/package.nix b/pkgs/by-name/la/labctl/package.nix
index 231d0984b207..987b5461611d 100644
--- a/pkgs/by-name/la/labctl/package.nix
+++ b/pkgs/by-name/la/labctl/package.nix
@@ -36,6 +36,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "collection of helper tools for network engineers, while configuring and experimenting with their own network labs";
     homepage = "https://labctl.net";
+    changelog = "https://github.com/labctl/labctl/releases";
     license = licenses.asl20;
     maintainers = [ ];
     mainProgram = "labctl";

From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] qgroundcontrol: add changelog
Date: Thu, 05 Sep 2024 18:16:50 +0000
Message-ID: <339867.patch.54bda8090bf8@nixpkgs.nixlore.dev>
In-Reply-To: <339867@nixpkgs.nixlore.dev>
References: <339867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339867/commits/54bda8090bf8495ee8905c653b8d57a9a8898e51
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qg/qgroundcontrol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index b48cd62aadbb..72f8a972f9ac 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Provides full ground station support and configuration for the PX4 and APM Flight Stacks";
     homepage = "https://qgroundcontrol.com/";
+    changelog = "https://github.com/mavlink/qgroundcontrol/blob/master/ChangeLog.md";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [

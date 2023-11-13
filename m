From: "Silvan Mosberger" <github@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update doc/build-helpers/images/dockertools.section.md
Date: Mon, 13 Nov 2023 14:11:20 +0000
Message-ID: <267220.patch.df2bdbfca7d3@nixpkgs.nixlore.dev>
In-Reply-To: <267220@nixpkgs.nixlore.dev>
References: <267220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267220/commits/df2bdbfca7d37c4bed21ed03aee088e694356952
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/images/dockertools.section.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 38920bd8da4e..08d2f33b2958 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -376,7 +376,6 @@ buildLayeredImage {
   name = "shadow-layered";
 
   fakeRootCommands = ''
-    #!${pkgs.runtimeShell}
     ${pkgs.dockerTools.shadowSetup}
   '';
   enableFakechroot = true;

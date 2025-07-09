From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matter-compiler: run updater
Date: Wed, 09 Jul 2025 14:50:01 +0000
Message-ID: <423802.patch.66f524c826bb@nixpkgs.nixlore.dev>
In-Reply-To: <423802@nixpkgs.nixlore.dev>
References: <423802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423802/commits/66f524c826bb1268c5866f97d15e4c4cf07ebb74
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matter-compiler/Gemfile.lock | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matter-compiler/Gemfile.lock b/pkgs/by-name/ma/matter-compiler/Gemfile.lock
index 230b99d91a63..b6be030c592b 100644
--- a/pkgs/by-name/ma/matter-compiler/Gemfile.lock
+++ b/pkgs/by-name/ma/matter-compiler/Gemfile.lock
@@ -10,4 +10,4 @@ DEPENDENCIES
   matter_compiler
 
 BUNDLED WITH
-   2.1.4
+   2.6.9

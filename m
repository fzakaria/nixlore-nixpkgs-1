From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ca: fix description formatting
Date: Mon, 28 Oct 2024 14:03:49 +0000
Message-ID: <351895.patch.1a6638aeb15c@nixpkgs.nixlore.dev>
In-Reply-To: <351895@nixpkgs.nixlore.dev>
References: <351895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351895/commits/1a6638aeb15c3f986dd1fcd7297135eb8d676f0f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now most of the text is treated as a code block
---
 nixos/modules/security/ca.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index 8aae6eb3f29b..76c1010f4199 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -24,7 +24,8 @@ in
       internal = true;
     };
 
-    security.pki.useCompatibleBundle = mkEnableOption ''usage of a compatibility bundle.
+    security.pki.useCompatibleBundle = mkEnableOption ''
+      usage of a compatibility bundle.
 
       Such a bundle consists exclusively of `BEGIN CERTIFICATE` and no `BEGIN TRUSTED CERTIFICATE`,
       which is an OpenSSL specific PEM format.

From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron_33-bin: mark as insecure because it's EOL
Date: Fri, 11 Apr 2025 12:14:07 +0000
Message-ID: <397918.patch.37c90f2fd205@nixpkgs.nixlore.dev>
In-Reply-To: <397918@nixpkgs.nixlore.dev>
References: <397918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397918/commits/37c90f2fd20598ccd21e9a89bfb9b24059ca276e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/blob/3041fd66cddac32cd1dc6a129e1edd46fe2c77ce/docs/tutorial/electron-timelines.md
---
 pkgs/development/tools/electron/binary/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index a000917e6136..fc526ec15c7f 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -58,7 +58,7 @@ let
     ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     # https://www.electronjs.org/docs/latest/tutorial/electron-timelines
-    knownVulnerabilities = optional (versionOlder version "33.0.0") "Electron version ${version} is EOL";
+    knownVulnerabilities = optional (versionOlder version "34.0.0") "Electron version ${version} is EOL";
   };
 
   fetcher =

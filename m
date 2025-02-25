From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/home-assistant: drop mic92
Date: Tue, 25 Feb 2025 12:07:57 +0000
Message-ID: <384995.patch.2b06a3475dd2@nixpkgs.nixlore.dev>
In-Reply-To: <384995@nixpkgs.nixlore.dev>
References: <384995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384995/commits/2b06a3475dd2d2ddf957889cb8c8d6ced858967e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stop doing home-automation a while ago.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6fce487c6ed5..273a4e3f460b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -515,7 +515,6 @@ with lib.maintainers;
     members = [
       fab
       hexa
-      mic92
     ];
     scope = "Maintain the Home Assistant ecosystem";
     shortName = "Home Assistant";

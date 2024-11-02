From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] atlassian-confluence: remove techknowlogick from maintainers
Date: Sat, 02 Nov 2024 03:27:17 +0000
Message-ID: <353049.patch.fdf9f7e1ee8e@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049/commits/fdf9f7e1ee8e4c477883fdcfb78929747bd89295
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/confluence.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/atlassian/confluence.nix b/pkgs/servers/atlassian/confluence.nix
index ea33a66ee044..a4a547c8b161 100644
--- a/pkgs/servers/atlassian/confluence.nix
+++ b/pkgs/servers/atlassian/confluence.nix
@@ -46,6 +46,6 @@ lib.warnIf (crowdProperties != null) "Using `crowdProperties` is deprecated!"
     homepage = "https://www.atlassian.com/software/confluence";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ willibutz ciil techknowlogick ];
+    maintainers = with maintainers; [ willibutz ciil ];
   };
 })

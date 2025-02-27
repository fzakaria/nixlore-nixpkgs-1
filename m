From: =?utf-8?q?Stefan_N=C3=BCrnberger?= <stefan.nuernberger@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lavacli: update maintainers to team cyberus
Date: Thu, 27 Feb 2025 15:57:59 +0000
Message-ID: <385581.patch.672da88f69ad@nixpkgs.nixlore.dev>
In-Reply-To: <385581@nixpkgs.nixlore.dev>
References: <385581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385581/commits/672da88f69ad5147cd9f10534d3c7338b73f7d7e
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavacli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lavacli/package.nix b/pkgs/by-name/la/lavacli/package.nix
index 0e411aab449a..7bf975bc7173 100644
--- a/pkgs/by-name/la/lavacli/package.nix
+++ b/pkgs/by-name/la/lavacli/package.nix
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://lava.gitlab.io/lavacli/";
     changelog = "https://gitlab.com/lava/lavacli/-/commits/v${version}?ref_type=tags";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ snu ];
+    maintainers = lib.teams.cyberus.members;
     mainProgram = "lavacli";
   };
 }

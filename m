From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] octoprint: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:47 +0000
Message-ID: <383487.patch.9af28577c63a@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/9af28577c63a14d10fecc90ecec80629310bcdf9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/by-name/oc/octoprint/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 4a9d9b5d02b7..1079e1941456 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -232,8 +232,6 @@ let
                 setup.py
             '';
 
-          dontUseSetuptoolsCheck = true;
-
           preCheck = ''
             export HOME=$(mktemp -d)
             rm pytest.ini

From: "James Adam" <44219367+therustycrab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add purefns
Date: Sat, 09 Mar 2024 22:08:27 +0000
Message-ID: <294581.patch.5d39c18634f5@nixpkgs.nixlore.dev>
In-Reply-To: <294581@nixpkgs.nixlore.dev>
References: <294581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294581/commits/5d39c18634f5b803e2664c9959671cb89ef4d0a0
X-GitHub-Login: purefns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 5 +++++
 pkgs/development/python-modules/hpfeeds/default.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1cba31c18d0b..bd3de55ded45 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15784,6 +15784,11 @@
     githubId = 5636;
     name = "Steve Purcell";
   };
+  purefns = {
+    name = "James Adam";
+    github = "purefns";
+    githubId = 44219367;
+  };
   putchar = {
     email = "slim.cadoux@gmail.com";
     matrix = "@putch4r:matrix.org";
diff --git a/pkgs/development/python-modules/hpfeeds/default.nix b/pkgs/development/python-modules/hpfeeds/default.nix
index cd10acde4c2c..b05a67c5e16d 100644
--- a/pkgs/development/python-modules/hpfeeds/default.nix
+++ b/pkgs/development/python-modules/hpfeeds/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     description = "Honeynet Project generic authenticated datafeed protocol";
     homepage = "https://github.com/hpfeeds/hpfeeds";
     license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ purefns ];
   };
 }

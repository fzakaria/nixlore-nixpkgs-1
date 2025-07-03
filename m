From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.omnigres: 0-unstable-2025-06-03 -> 0-unstable-2025-06-27
Date: Thu, 03 Jul 2025 15:28:27 +0000
Message-ID: <422122.patch.53b89aca2bec@nixpkgs.nixlore.dev>
In-Reply-To: <422122@nixpkgs.nixlore.dev>
References: <422122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422122/commits/53b89aca2becb7ac2a28dfe91590e16784ad0aeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/omnigres.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
index c422de9becd9..978f82b79a44 100644
--- a/pkgs/servers/sql/postgresql/ext/omnigres.nix
+++ b/pkgs/servers/sql/postgresql/ext/omnigres.nix
@@ -20,13 +20,13 @@ let
 in
 postgresqlBuildExtension (finalAttrs: {
   pname = "omnigres";
-  version = "0-unstable-2025-06-03";
+  version = "0-unstable-2025-06-27";
 
   src = fetchFromGitHub {
     owner = "omnigres";
     repo = "omnigres";
-    rev = "d347be5ae1d79645ac277d19080eacba7b229cf8";
-    hash = "sha256-LKsH+aeLg7v2RfK80D3mgXdPB8jMIv5uFdf+3c5Z0vA=";
+    rev = "f1b35e623b2583d1124c593f0d9c8466d8fa3a56";
+    hash = "sha256-FiZuXvY+1qyLTnxZ9Y5MP9SxM4wncX4L4rDJEa6O7NE=";
   };
 
   strictDeps = true;

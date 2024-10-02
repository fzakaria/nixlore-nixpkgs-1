From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] patroni: 3.3.2 -> 3.3.3
Date: Wed, 02 Oct 2024 14:12:47 +0000
Message-ID: <345933.patch.85eeb641b1cb@nixpkgs.nixlore.dev>
In-Reply-To: <345933@nixpkgs.nixlore.dev>
References: <345933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345933/commits/85eeb641b1cb30a16ad77fb66c4f56c16c1183b4
X-GitHub-Login: BlankParticle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/patroni/patroni/blob/v3.3.3/docs/releases.rst#version-333
---
 pkgs/servers/sql/patroni/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/patroni/default.nix b/pkgs/servers/sql/patroni/default.nix
index 844fbafec65c..369b3cc836b6 100644
--- a/pkgs/servers/sql/patroni/default.nix
+++ b/pkgs/servers/sql/patroni/default.nix
@@ -6,13 +6,13 @@
 
 pythonPackages.buildPythonApplication rec {
   pname = "patroni";
-  version = "3.3.2";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "zalando";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-7Tq7i6AH6tt9Uyx276rVBwvbxxETRyVKnhhTijW02sU=";
+    sha256 = "sha256-LIdW62LLEmsQZJMbInb1vbKaKgEEBBU1HGyLLNitjjg=";
   };
 
   propagatedBuildInputs = with pythonPackages; [

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/55] python313Packages.iottycloud: fix tag and hash
Date: Fri, 03 Jan 2025 14:30:42 +0000
Message-ID: <370625.patch.8474e7afed56@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/8474e7afed5675c7061d3a6a90b0a93b05a31b1c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iottycloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iottycloud/default.nix b/pkgs/development/python-modules/iottycloud/default.nix
index 079093f6fef4..fd50d50013be 100644
--- a/pkgs/development/python-modules/iottycloud/default.nix
+++ b/pkgs/development/python-modules/iottycloud/default.nix
@@ -16,8 +16,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pburgio";
     repo = "iottyCloud";
-    tag = "v${version}";
-    hash = "sha256-EtAAUyVL7FTn0VoGmU5bU9XouMuEQUOx2t6j/wd1OEo=";
+    tag = version;
+    hash = "sha256-tsCa87BdwKumsv5N0lAPZmMIfm2W6Pw0LS3sF9c/oRA=";
   };
 
   build-system = [ hatchling ];

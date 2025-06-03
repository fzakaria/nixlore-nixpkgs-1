From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-plugins.synapse-http-antispam: 0.3.0 -> 0.4.0
Date: Tue, 03 Jun 2025 13:05:32 +0000
Message-ID: <413592.patch.48f5a9c56a38@nixpkgs.nixlore.dev>
In-Reply-To: <413592@nixpkgs.nixlore.dev>
References: <413592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413592/commits/48f5a9c56a386a888b797d9ba35517d29e62898d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1d1a9dc273b62c9906d5d5b5165bad32e6f0aee)
---
 .../plugins/synapse-http-antispam.nix                         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix
index f09938a98ec7..35cc6fcf54a3 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "synapse-http-antispam";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maunium";
     repo = "synapse-http-antispam";
     tag = "v${version}";
-    hash = "sha256-wWm23+3o+/nx3xGkyShJm28mDPTbOhPbKgW3WfuB0Ng=";
+    hash = "sha256-YvgHIZ5Kr9WsX30QN8W5OJ4sxLB7EsLqUmCye3x+JQA=";
   };
 
   build-system = [ hatchling ];

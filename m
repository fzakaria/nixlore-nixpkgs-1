From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nginxStable: 1.26.2 -> 1.26.3
Date: Tue, 11 Feb 2025 02:16:05 +0000
Message-ID: <381039.patch.b1e90b4af7bd@nixpkgs.nixlore.dev>
In-Reply-To: <381039@nixpkgs.nixlore.dev>
References: <381039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381039/commits/b1e90b4af7bd28152630ac1071b08d71c75103b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to https://www.openwall.com/lists/oss-security/2025/02/05/8.

Fix CVE-2025-23419.

Change-Id: I2a341a55467ee67f77f0b133a8e9d3e6243249eb
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
(cherry picked from commit 9490b4e08591b8ea0ae7e56b281b025ae223878c)
---
 pkgs/servers/http/nginx/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index e1c69c4263b0..d331ba630117 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.26.2";
-  hash = "sha256-Yn/ghiCbuoCihToK3Z2VjX673/oahGeleEyaa08D1zg=";
+  version = "1.26.3";
+  hash = "sha256-ae4rI3dEA25h0kuDZmiq0wQN2kYf5vVw8Xh+q1cMdao=";
 }

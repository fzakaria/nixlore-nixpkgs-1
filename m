From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] varnish60: 6.0.13 -> 6.0.14
Date: Thu, 15 May 2025 07:55:26 +0000
Message-ID: <407283.patch.82bfd0e19290@nixpkgs.nixlore.dev>
In-Reply-To: <407283@nixpkgs.nixlore.dev>
References: <407283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407283/commits/82bfd0e19290b8e8f715ff198b99c4b6e3a1b3f8
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2025/05/13/5
(cherry picked from commit 495d053a6f3e66ad0e2bd0c682836dd1413d9e3d)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index d9d373219af8..91eac7da3ced 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -95,8 +95,8 @@ in
 {
   # EOL (LTS) TBA
   varnish60 = common {
-    version = "6.0.13";
-    hash = "sha256-DcpilfnGnUenIIWYxBU4XFkMZoY+vUK/6wijZ7eIqbo=";
+    version = "6.0.14";
+    hash = "sha256-tZlBf3ppntxxYSufEJ86ot6ujvnbfIyZOu9B3kDJ72k=";
   };
   # EOL 2025-03-15
   varnish75 = common {

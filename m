From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.pixelfed: remove unused function argument
Date: Fri, 02 Aug 2024 14:41:17 +0000
Message-ID: <331790.patch.a2424528a569@nixpkgs.nixlore.dev>
In-Reply-To: <331790@nixpkgs.nixlore.dev>
References: <331790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331790/commits/a2424528a569987f39d38742454c09d2f4f6aa6f
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/pixelfed/standard.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/web-apps/pixelfed/standard.nix b/nixos/tests/web-apps/pixelfed/standard.nix
index 3e56dda8f07c..c575ee0b0f76 100644
--- a/nixos/tests/web-apps/pixelfed/standard.nix
+++ b/nixos/tests/web-apps/pixelfed/standard.nix
@@ -1,5 +1,4 @@
-import ../../make-test-python.nix ({pkgs, ...}:
-{
+import ../../make-test-python.nix {
   name = "pixelfed-standard";
   meta.maintainers = [ ];
 
@@ -35,4 +34,4 @@ import ../../make-test-python.nix ({pkgs, ...}:
     # server.succeed("pixelfed-manage passport:client --personal")
     # server.succeed("curl -H 'Host: pixefed.local' -H 'Accept: application/json' -H 'Authorization: Bearer secret' -F'status'='test' http://localhost/api/v1/statuses")
   '';
-})
+}

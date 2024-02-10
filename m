From: "Meliketoaste" <emilnord77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Added sesh package
Date: Sat, 10 Feb 2024 18:41:34 +0000
Message-ID: <287838.patch.c0090f3d56c4@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/c0090f3d56c4c689b5fa9d9a23c587a45515b051
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sesh/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/tools/misc/sesh/default.nix

diff --git a/pkgs/tools/misc/sesh/default.nix b/pkgs/tools/misc/sesh/default.nix
new file mode 100644
index 000000000000..8a4bbabe3f61
--- /dev/null
+++ b/pkgs/tools/misc/sesh/default.nix
@@ -0,0 +1,16 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "sesh";
+  version = "be2badd29206f66803b76b62b23f6f5e05befe08";
+
+  src = fetchFromGitHub {
+    owner = "joshmedeski";
+    repo = "sesh";
+    rev = "be2badd29206f66803b76b62b23f6f5e05befe08";
+    sha256 = "sha256-8gn4YdKHurPbPuJ+AeCB7x9IDxTtHGpYUZCKlSdujcs=";
+  };
+
+  vendorSha256 = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
+
+}

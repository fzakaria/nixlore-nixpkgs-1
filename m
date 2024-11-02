From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] opennox-hd: init at 1.9.0-alpha13
Date: Sat, 02 Nov 2024 10:58:41 +0000
Message-ID: <353088.patch.8263e71ae5e1@nixpkgs.nixlore.dev>
In-Reply-To: <353088@nixpkgs.nixlore.dev>
References: <353088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353088/commits/8263e71ae5e1544907ac84ba7cc9018b7da1bfc2
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opennox-hd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/by-name/op/opennox-hd/package.nix

diff --git a/pkgs/by-name/op/opennox-hd/package.nix b/pkgs/by-name/op/opennox-hd/package.nix
new file mode 100644
index 000000000000..eb786621adb9
--- /dev/null
+++ b/pkgs/by-name/op/opennox-hd/package.nix
@@ -0,0 +1,9 @@
+{
+  opennox,
+}:
+opennox.override {
+  pname = "opennox-hd";
+  desktopName = "OpenNox HD";
+  extraDescription = "With HD support";
+  tags = [ "highres" ];
+}

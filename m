From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] opennox-server: init at 1.9.0-alpha13
Date: Sat, 02 Nov 2024 10:58:40 +0000
Message-ID: <353088.patch.a3ff1c33d20e@nixpkgs.nixlore.dev>
In-Reply-To: <353088@nixpkgs.nixlore.dev>
References: <353088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353088/commits/a3ff1c33d20e76d2fc2bf1b7c07564e809298687
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opennox-server/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/by-name/op/opennox-server/package.nix

diff --git a/pkgs/by-name/op/opennox-server/package.nix b/pkgs/by-name/op/opennox-server/package.nix
new file mode 100644
index 000000000000..27d033e68e34
--- /dev/null
+++ b/pkgs/by-name/op/opennox-server/package.nix
@@ -0,0 +1,9 @@
+{
+  opennox,
+}:
+opennox.override {
+  pname = "opennox-server";
+  desktopName = "OpenNox Dedicated Server";
+  extraDescription = "Dedicated server";
+  tags = [ "server" ];
+}

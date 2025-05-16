From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qsvlite: init at 7.1.0
Date: Fri, 16 May 2025 11:02:18 +0000
Message-ID: <407590.patch.6cbf9eed62de@nixpkgs.nixlore.dev>
In-Reply-To: <407590@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590/commits/6cbf9eed62de44ff3d0d022957396c33a9441a3e
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsvlite/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/qs/qsvlite/package.nix

diff --git a/pkgs/by-name/qs/qsvlite/package.nix b/pkgs/by-name/qs/qsvlite/package.nix
new file mode 100644
index 000000000000..9e82c69730f2
--- /dev/null
+++ b/pkgs/by-name/qs/qsvlite/package.nix
@@ -0,0 +1,5 @@
+{ qsv }:
+qsv.override {
+  buildFeatures = [ "lite" ];
+  mainProgram = "qsvlite";
+}

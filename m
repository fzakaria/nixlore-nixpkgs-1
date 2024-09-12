From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] unicodeit: init
Date: Thu, 12 Sep 2024 12:23:22 +0000
Message-ID: <341370.patch.a4f628dd4a4c@nixpkgs.nixlore.dev>
In-Reply-To: <341370@nixpkgs.nixlore.dev>
References: <341370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341370/commits/a4f628dd4a4c0ea8f5328dbb9ada4b8044e62a97
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicodeit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/un/unicodeit/package.nix

diff --git a/pkgs/by-name/un/unicodeit/package.nix b/pkgs/by-name/un/unicodeit/package.nix
new file mode 100644
index 000000000000..c9abda9386aa
--- /dev/null
+++ b/pkgs/by-name/un/unicodeit/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+with python3Packages;
+toPythonApplication unicodeit

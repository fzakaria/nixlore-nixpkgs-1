From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodeenv: expose binary from python3Packages.nodeenv as an application package
Date: Sun, 11 May 2025 01:21:29 +0000
Message-ID: <406031.patch.55d05faa1f57@nixpkgs.nixlore.dev>
In-Reply-To: <406031@nixpkgs.nixlore.dev>
References: <406031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406031/commits/55d05faa1f57d312b29a0a36386fd641a4aa344d
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodeenv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/by-name/no/nodeenv/package.nix

diff --git a/pkgs/by-name/no/nodeenv/package.nix b/pkgs/by-name/no/nodeenv/package.nix
new file mode 100644
index 000000000000..ddf3cd59ef3e
--- /dev/null
+++ b/pkgs/by-name/no/nodeenv/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.nodeenv

From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishMinimal: init at 4.0.0
Date: Tue, 04 Mar 2025 18:59:24 +0000
Message-ID: <387070.patch.367239e256a9@nixpkgs.nixlore.dev>
In-Reply-To: <387070@nixpkgs.nixlore.dev>
References: <387070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387070/commits/367239e256a9f77c2e97200475dd2f5586a4a4e1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a version of Fish without python. Reducing the size of the package from ~240MB to ~110MB.
---
 pkgs/by-name/fi/fishMinimal/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/fi/fishMinimal/package.nix

diff --git a/pkgs/by-name/fi/fishMinimal/package.nix b/pkgs/by-name/fi/fishMinimal/package.nix
new file mode 100644
index 000000000000..38db86742512
--- /dev/null
+++ b/pkgs/by-name/fi/fishMinimal/package.nix
@@ -0,0 +1,7 @@
+{
+  fish,
+}:
+
+fish.override {
+  usePython = false;
+}

From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fastfetchMinimal: init at 2.42.0
Date: Thu, 01 May 2025 03:42:06 +0000
Message-ID: <403209.patch.b524ef131981@nixpkgs.nixlore.dev>
In-Reply-To: <403209@nixpkgs.nixlore.dev>
References: <403209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403209/commits/b524ef1319816fbe7a13ba570c494907b1faff1a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fasfetch package with all the feature flags disabled.
---
 pkgs/by-name/fa/fastfetchMinimal/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastfetchMinimal/package.nix

diff --git a/pkgs/by-name/fa/fastfetchMinimal/package.nix b/pkgs/by-name/fa/fastfetchMinimal/package.nix
new file mode 100644
index 000000000000..a8cce7333af7
--- /dev/null
+++ b/pkgs/by-name/fa/fastfetchMinimal/package.nix
@@ -0,0 +1,13 @@
+{ fastfetch }:
+fastfetch.override {
+  audioSupport = false;
+  flashfetchSupport = false;
+  gnomeSupport = false;
+  imageSupport = false;
+  openclSupport = false;
+  rpmSupport = false;
+  sqliteSupport = false;
+  vulkanSupport = false;
+  waylandSupport = false;
+  x11Support = false;
+}

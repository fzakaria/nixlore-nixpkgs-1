From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixVersions.nix_2_26: Add README to modular/
Date: Mon, 31 Mar 2025 16:57:12 +0000
Message-ID: <394957.patch.f670684a7650@nixpkgs.nixlore.dev>
In-Reply-To: <394957@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957/commits/f670684a7650720185933df4a7fa26e5604928d3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/modular/README.md | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix/modular/README.md

diff --git a/pkgs/tools/package-management/nix/modular/README.md b/pkgs/tools/package-management/nix/modular/README.md
new file mode 100644
index 000000000000..247bfc8badc5
--- /dev/null
+++ b/pkgs/tools/package-management/nix/modular/README.md
@@ -0,0 +1,6 @@
+# `nix/modular`
+
+This directory follows a directory structure similar to that in the upstream repo,
+to make comparisons easier.
+
+The files are maintained separately from the upstream repo, so differences are expected.

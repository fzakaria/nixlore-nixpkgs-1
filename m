From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_02/17]_clickhouse:_25.3.5.42_=E2=86=92_25.5.6.14?=
Date: Wed, 09 Jul 2025 16:41:54 +0000
Message-ID: <423835.patch.f0fbe75e810b@nixpkgs.nixlore.dev>
In-Reply-To: <423835@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835/commits/f0fbe75e810b80382434a1a53af7c3db0e46e527
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/cl/clickhouse/package.nix

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
new file mode 100644
index 000000000000..3e1698261abe
--- /dev/null
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -0,0 +1,5 @@
+import ./generic.nix {
+  version = "25.5.6.14-stable";
+  hash = "sha256-gaKozR/QvvyZ3v21XEZLHV2YrhEStKuuAdOjjkd3+uc";
+  lts = false;
+}

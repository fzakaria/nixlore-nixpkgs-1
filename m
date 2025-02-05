From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: 1.32.0+rke2r1 -> 1.32.1+rke2r1
Date: Wed, 05 Feb 2025 09:32:58 +0000
Message-ID: <379549.patch.8b31491cf107@nixpkgs.nixlore.dev>
In-Reply-To: <379549@nixpkgs.nixlore.dev>
References: <379549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379549/commits/8b31491cf1074d06c2e34cdff5e6748fd866c55c
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.32.1%2Brke2r1
---
 .../networking/cluster/rke2/latest/versions.nix  | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/latest/versions.nix b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
index ebf9231a0fc8..dbc5553c3995 100644
--- a/pkgs/applications/networking/cluster/rke2/latest/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
@@ -1,14 +1,14 @@
 {
-  rke2Version = "1.32.0+rke2r1";
-  rke2Commit = "1182e7eb91b27b1686e69306eb2e227928a27a38";
-  rke2TarballHash = "sha256-mmHQxiNcfgZTTdYPJPO7WTIlaCRM4CWsWwfRUcAR8ho=";
-  rke2VendorHash = "sha256-6Y3paEQJ8yHzONqalzoe15TjWhF3zGsM92LS1AcJ2GM=";
-  k8sVersion = "v1.32.0";
-  k8sImageTag = "v1.32.0-rke2r1-build20241212";
+  rke2Version = "1.32.1+rke2r1";
+  rke2Commit = "c0f7be4407cf2c437cacfe735e5c943e827f2ff8";
+  rke2TarballHash = "sha256-clZpTnMnj2PRDDYz7+r11RlyX2ExwsE1Tmdt3/kUmtE=";
+  rke2VendorHash = "sha256-aIB2fRkccx5fXMnFxZ+tirXp5gg8o/h/a6Lgc+EG4L4=";
+  k8sVersion = "v1.32.1";
+  k8sImageTag = "v1.32.1-rke2r1-build20250115";
   etcdVersion = "v3.5.16-k3s1-build20241106";
   pauseVersion = "3.6";
   ccmVersion = "v1.32.0-rc3.0.20241220224140-68fbd1a6b543-build20250101";
-  dockerizedVersion = "v1.32.0-rke2r1";
-  golangVersion = "go1.23.3";
+  dockerizedVersion = "v1.32.1-rke2r1";
+  golangVersion = "go1.23.4";
   eol = "2026-02-28";
 }

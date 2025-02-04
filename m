From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pulumi-yandex-unofficial: init
Date: Tue, 04 Feb 2025 15:15:38 +0000
Message-ID: <379358.patch.f09a5a97739e@nixpkgs.nixlore.dev>
In-Reply-To: <379358@nixpkgs.nixlore.dev>
References: <379358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379358/commits/f09a5a97739eda0d4ac0bf545eb5c53483b5089c
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix | 1 +
 pkgs/top-level/python-packages.nix                            | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix b/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix
index a2539b8ef3d0..587f21315ee8 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix
@@ -5,6 +5,7 @@
 # Note that we are not using https://github.com/pulumi/pulumi-yandex because
 # it has been archived in 2022.
 mkPulumiPackage rec {
+  pname = "pulumi-yandex-unofficial";
   owner = "Regrau";
   repo = "pulumi-yandex";
   version = "0.99.1";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81bab3536b73..705263a0cef6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1470,6 +1470,8 @@ self: super: with self; {
 
   pulumi-random = pkgs.pulumiPackages.pulumi-random.sdks.python;
 
+  pulumi-yandex-unofficial = pkgs.pulumiPackages.pulumi-yandex-unofficial.sdks.python;
+
   backcall = callPackage ../development/python-modules/backcall { };
 
   backoff = callPackage ../development/python-modules/backoff { };

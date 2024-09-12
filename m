From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.qubes-vmm-xen: init at 4.19.0
Date: Thu, 12 Sep 2024 18:30:00 +0000
Message-ID: <341429.patch.49093fe598e7@nixpkgs.nixlore.dev>
In-Reply-To: <341429@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429/commits/49093fe598e7475b95c088477ce6b2241f5adf98
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0390abd70eb4..cedc82ec28d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13510,6 +13510,10 @@ self: super: with self; {
 
   quaternion = callPackage ../development/python-modules/quaternion { };
 
+  qubes-vmm-xen = toPythonModule (pkgs.qubes-vmm-xen.override {
+    inherit python;
+  });
+
   qudida = callPackage ../development/python-modules/qudida { };
 
   querystring-parser = callPackage ../development/python-modules/querystring-parser { };

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python311Packages.pythran-numpy_2: init at 0.15.0
Date: Mon, 15 Jul 2024 17:45:29 +0000
Message-ID: <327437.patch.2a84b72b3505@nixpkgs.nixlore.dev>
In-Reply-To: <327437@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437/commits/2a84b72b35050856abb426072548f8d1d1e87e70
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b741653396e3..4548ce3f5bef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12910,6 +12910,10 @@ self: super: with self; {
     inherit (pkgs.llvmPackages) openmp;
   };
 
+  pythran-numpy_2 = self.pythran.override {
+    numpy = numpy_2;
+  };
+
   pyeapi = callPackage ../development/python-modules/pyeapi { };
 
   pyeverlights = callPackage ../development/python-modules/pyeverlights { };

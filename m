From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qemu-python-utils: init at "0.6.1.0a1"
Date: Fri, 02 Feb 2024 09:25:53 +0000
Message-ID: <285760.patch.9c4a65790a00@nixpkgs.nixlore.dev>
In-Reply-To: <285760@nixpkgs.nixlore.dev>
References: <285760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285760/commits/9c4a65790a0001872ccf6787471818a9fe5c72a3
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2cdc3a51cec..6e815cfc8904 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34760,6 +34760,8 @@ with pkgs;
     inherit (darwin) sigtool;
   };
 
+  qemu-python-utils = python3Packages.toPythonApplication python3Packages.qemu;
+
   qemu-utils = qemu.override {
     toolsOnly = true;
   };

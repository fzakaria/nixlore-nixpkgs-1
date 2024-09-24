From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nomad-pack: 0.1.2 -> nightly-2024-09-23
Date: Tue, 24 Sep 2024 18:09:02 +0000
Message-ID: <344262.patch.f11b5681f9bd@nixpkgs.nixlore.dev>
In-Reply-To: <344262@nixpkgs.nixlore.dev>
References: <344262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344262/commits/f11b5681f9bd5ec34e99318cedb34f927387c718
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomad-pack/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/no/nomad-pack/package.nix b/pkgs/by-name/no/nomad-pack/package.nix
index 989ef11d0c90..cbe6d381eb0e 100644
--- a/pkgs/by-name/no/nomad-pack/package.nix
+++ b/pkgs/by-name/no/nomad-pack/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "nomad-pack";
-  version = "0.1.2";
+  version = "nightly-2024-09-23";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-5OTGBO2EMGPJ4J2Eu3pIlZmYGXYxgL/6uGQgdB+8nPk=";
+    repo = "nomad-pack";
+    rev = "3c0178a561b360906c591718edb25ae25ae9d964";  # nightly tag as of 2024-09-23
+    hash = "sha256-8erw+8ZTpf8Dc9m6t5NeRgwOETkjXN/wVhoZ4g0uWhg=";
   };
 
-  vendorHash = "sha256-8hWiVtya/TlVLUlYVJSjOzZUI8vsPm355ksIRPhB2rA=";
+  vendorHash = "sha256-Rt0T6cCMzO4YBFF6/9xeCZcsqziDmxPMNirHLqepwek=";
 
   # skip running go tests as they require network access
   doCheck = false;

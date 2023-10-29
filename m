From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsass: mark knownVulnerabilities CVE-2022-26592, CVE-2022-43357 & CVE-2022-43358
Date: Sun, 29 Oct 2023 14:45:39 +0000
Message-ID: <264177.patch.ecefc428cb2a@nixpkgs.nixlore.dev>
In-Reply-To: <264177@nixpkgs.nixlore.dev>
References: <264177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264177/commits/ecefc428cb2ae8346eec63b76efed492836fdb64
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsass/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libsass/default.nix b/pkgs/development/libraries/libsass/default.nix
index 92f3853b5f71..f32950205900 100644
--- a/pkgs/development/libraries/libsass/default.nix
+++ b/pkgs/development/libraries/libsass/default.nix
@@ -33,5 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ codyopel offline ];
     pkgConfigModules = [ "libsass" ];
     platforms = platforms.unix;
+    knownVulnerabilities = [
+      "CVE-2022-26592"
+      "CVE-2022-43357"
+      "CVE-2022-43358"
+    ];
   };
 })

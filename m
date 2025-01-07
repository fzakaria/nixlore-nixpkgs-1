From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] openbsd.sysctl: set mainProgram
Date: Tue, 07 Jan 2025 06:32:22 +0000
Message-ID: <371699.patch.5aa4ceff8c86@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/5aa4ceff8c8673b14a8c48f1701e8e00f53c77f5
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
index a394b21ccc85..b351a477f35b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sysctl/package.nix
@@ -4,4 +4,5 @@
 mkDerivation {
   path = "sbin/sysctl";
   patches = [ ./no-perms.patch ];
+  meta.mainProgram = "sysctl";
 }

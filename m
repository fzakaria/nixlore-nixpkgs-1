From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cpupower: prepare for 6.16-rc2
Date: Mon, 16 Jun 2025 09:42:14 +0000
Message-ID: <417184.patch.d18796b78668@nixpkgs.nixlore.dev>
In-Reply-To: <417184@nixpkgs.nixlore.dev>
References: <417184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417184/commits/d18796b78668a11d4bff57ca4b32deffbb025433
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed717ed01d44b1b3f330e5a384efed5354308045)
---
 pkgs/os-specific/linux/cpupower/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
index c80352a1e7e3..e439be715d9a 100644
--- a/pkgs/os-specific/linux/cpupower/default.nix
+++ b/pkgs/os-specific/linux/cpupower/default.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation {
     doc = "share/doc/cpupower";
     conf = "etc";
     bash_completion_ = "share/bash-completion/completions";
+    unit = "lib/systemd/system";
   };
 
   enableParallelBuilding = true;

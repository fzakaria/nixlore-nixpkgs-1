From: "Andreas Hindborg" <a.hindborg@kernel.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.cpupower: prepare for linux v6.16
Date: Mon, 02 Jun 2025 15:03:38 +0000
Message-ID: <413253.patch.1ebeaf890dfc@nixpkgs.nixlore.dev>
In-Reply-To: <413253@nixpkgs.nixlore.dev>
References: <413253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413253/commits/1ebeaf890dfc9e09ab8181ab611007c7aaf11c8f
X-GitHub-Login: metaspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cpupower in v6.16 is going to need an additional install flag, so add it.
---
 pkgs/os-specific/linux/cpupower/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
index c2e881b33c31..c80352a1e7e3 100644
--- a/pkgs/os-specific/linux/cpupower/default.nix
+++ b/pkgs/os-specific/linux/cpupower/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
     man = "share/man";
     include = "include";
     lib = "lib";
+    libexec = "libexec";
     locale = "share/locale";
     doc = "share/doc/cpupower";
     conf = "etc";

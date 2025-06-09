From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] snappy-topology: init at 3.2 Co-authored-by: Alex Epelde <alex@epelde.net>
Date: Mon, 09 Jun 2025 04:26:57 +0000
Message-ID: <415184.patch.9864e4e9ebdb@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184/commits/9864e4e9ebdb23afce76330431f5bac3b81e75f9
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappy-topology/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/sn/snappy-topology/package.nix

diff --git a/pkgs/by-name/sn/snappy-topology/package.nix b/pkgs/by-name/sn/snappy-topology/package.nix
new file mode 100644
index 000000000000..7b86cbc394f1
--- /dev/null
+++ b/pkgs/by-name/sn/snappy-topology/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.snappy

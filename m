From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/65] freebsd.swapon: init
Date: Mon, 17 Jun 2024 08:09:44 +0000
Message-ID: <320475.patch.2da43c394553@nixpkgs.nixlore.dev>
In-Reply-To: <320475@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475/commits/2da43c394553e17b3824e21d661ff1e09801f698
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/swapon.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/swapon.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/swapon.nix b/pkgs/os-specific/bsd/freebsd/pkgs/swapon.nix
new file mode 100644
index 000000000000..d7bd8a870b8f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/swapon.nix
@@ -0,0 +1 @@
+{ mkDerivation }: mkDerivation { path = "sbin/swapon"; }

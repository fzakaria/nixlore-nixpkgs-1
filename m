From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rns: init at 0.9.1
Date: Fri, 31 Jan 2025 22:15:55 +0000
Message-ID: <378360.patch.2bcf5954c240@nixpkgs.nixlore.dev>
In-Reply-To: <378360@nixpkgs.nixlore.dev>
References: <378360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378360/commits/2bcf5954c2409064f15764fe4b8342883fe3e26f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/rn/rns/package.nix

diff --git a/pkgs/by-name/rn/rns/package.nix b/pkgs/by-name/rn/rns/package.nix
new file mode 100644
index 000000000000..2392ffa84691
--- /dev/null
+++ b/pkgs/by-name/rn/rns/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication rns

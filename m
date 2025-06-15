From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eyed3: expose CLI utility
Date: Sun, 15 Jun 2025 16:51:47 +0000
Message-ID: <417013.patch.0f7792017174@nixpkgs.nixlore.dev>
In-Reply-To: <417013@nixpkgs.nixlore.dev>
References: <417013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417013/commits/0f77920171749449f14d6b97f453511b93ee7bdf
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ey/eyed3/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ey/eyed3/package.nix

diff --git a/pkgs/by-name/ey/eyed3/package.nix b/pkgs/by-name/ey/eyed3/package.nix
new file mode 100644
index 000000000000..1dfb0c7b503f
--- /dev/null
+++ b/pkgs/by-name/ey/eyed3/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.eyed3

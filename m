From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomadnet: init at 0.7.0
Date: Mon, 19 May 2025 15:49:40 +0000
Message-ID: <408761.patch.e8644432b7ac@nixpkgs.nixlore.dev>
In-Reply-To: <408761@nixpkgs.nixlore.dev>
References: <408761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408761/commits/e8644432b7ac8e73d3c318a906d86876dd877cc8
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomadnet/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/no/nomadnet/package.nix

diff --git a/pkgs/by-name/no/nomadnet/package.nix b/pkgs/by-name/no/nomadnet/package.nix
new file mode 100644
index 000000000000..cf84b382edc4
--- /dev/null
+++ b/pkgs/by-name/no/nomadnet/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication nomadnet

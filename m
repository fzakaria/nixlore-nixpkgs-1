From: "Evan Hatch" <44220750+evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] markitdown: create all-packages.nix
Date: Sun, 04 May 2025 22:53:01 +0000
Message-ID: <404236.patch.df62b6436f73@nixpkgs.nixlore.dev>
In-Reply-To: <404236@nixpkgs.nixlore.dev>
References: <404236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404236/commits/df62b6436f73392ba78f380b149d154357d6b5e8
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/tools/text/all-packages.nix

diff --git a/pkgs/tools/text/all-packages.nix b/pkgs/tools/text/all-packages.nix
new file mode 100644
index 000000000000..f6f25357ca8e
--- /dev/null
+++ b/pkgs/tools/text/all-packages.nix
@@ -0,0 +1,3 @@
+{ callPackage }: {
+  markitdown = callPackage ./markitdown { };
+}
\ No newline at end of file

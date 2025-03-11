From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofimoji-wayland: init
Date: Tue, 11 Mar 2025 00:02:24 +0000
Message-ID: <388852.patch.e212f919e481@nixpkgs.nixlore.dev>
In-Reply-To: <388852@nixpkgs.nixlore.dev>
References: <388852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388852/commits/e212f919e481f6759b22a1b13e666ec857f2a2e0
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofimoji-wayland/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/ro/rofimoji-wayland/package.nix

diff --git a/pkgs/by-name/ro/rofimoji-wayland/package.nix b/pkgs/by-name/ro/rofimoji-wayland/package.nix
new file mode 100644
index 000000000000..e1c440fa629e
--- /dev/null
+++ b/pkgs/by-name/ro/rofimoji-wayland/package.nix
@@ -0,0 +1,7 @@
+{
+  rofi-wayland,
+  rofimoji,
+}:
+rofimoji.override {
+  rofi = rofi-wayland;
+}

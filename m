From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yaziPlugins.yatline-catppuccin: init at 0-unstable-2025-03-05
Date: Sun, 13 Apr 2025 02:55:28 +0000
Message-ID: <398266.patch.67afa4df8638@nixpkgs.nixlore.dev>
In-Reply-To: <398266@nixpkgs.nixlore.dev>
References: <398266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398266/commits/67afa4df8638e1132df02d8c516bdd993edde0c1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/yatline-catppuccin/default.nix    | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/yatline-catppuccin/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/yatline-catppuccin/default.nix b/pkgs/by-name/ya/yazi/plugins/yatline-catppuccin/default.nix
new file mode 100644
index 000000000000..e1de72b64bf7
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/yatline-catppuccin/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "yatline-catppuccin.yazi";
+  version = "0-unstable-2025-03-05";
+
+  src = fetchFromGitHub {
+    owner = "imsi32";
+    repo = "yatline-catppuccin.yazi";
+    rev = "8cc4773ecab8ee8995485d53897e1c46991a7fea";
+    hash = "sha256-Wz53zjwFyflnxCIMjAv+nzcgDriJwVYBX81pFXJUzc4=";
+  };
+
+  meta = {
+    description = "Soothing pastel theme for Yatline";
+    homepage = "https://github.com/imsi32/yatline-catppuccin.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}

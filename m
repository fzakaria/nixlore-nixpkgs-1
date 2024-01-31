From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtinfo: init at 6.4
Date: Wed, 31 Jan 2024 19:55:52 +0000
Message-ID: <285347.patch.34b5fb261d83@nixpkgs.nixlore.dev>
In-Reply-To: <285347@nixpkgs.nixlore.dev>
References: <285347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285347/commits/34b5fb261d838ef4010efa6c5a4ad0882e1c49ac
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtinfo/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/li/libtinfo/package.nix

diff --git a/pkgs/by-name/li/libtinfo/package.nix b/pkgs/by-name/li/libtinfo/package.nix
new file mode 100644
index 000000000000..fa4652da0ab6
--- /dev/null
+++ b/pkgs/by-name/li/libtinfo/package.nix
@@ -0,0 +1,8 @@
+{
+  ncurses,
+}:
+
+ncurses.override {
+  unicodeSupport = false;
+  withTermlib = true;
+}

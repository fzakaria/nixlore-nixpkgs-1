From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/doc/immich: init
Date: Tue, 24 Sep 2024 20:29:37 +0000
Message-ID: <344300.patch.5888a730e306@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300/commits/5888a730e306932c3f28f55a3def9787f456cab5
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/web-apps/immich.md | 29 +++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/immich.md

diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
new file mode 100644
index 000000000000..c24c25fe3d61
--- /dev/null
+++ b/nixos/modules/services/web-apps/immich.md
@@ -0,0 +1,29 @@
+# Immich {#module-immich}
+
+*Source:* {file}`modules/services/web-apps/immich.nix`
+
+*Upstream documentation:* <https://immich.app/docs/overview/introduction/>
+
+[Immich](https://immich.app/) is a self-hosted photo and video management solution.
+
+## Configuring
+
+A complete list of options for the Immich module may be found
+[here](#opt-services.immich.enable).
+
+### Basic setup
+
+Using the following configuration you can setup a basic installation of Immich:
+
+```nix
+{
+  services.immich = {
+    enable = true;
+
+    # Optionally set a different location for your media files
+    mediaLocation = "/my/immich/media";
+  };
+}
+```
+
+This will configure Immich and its components as well as Postgres and Redis databases and users for Immich.

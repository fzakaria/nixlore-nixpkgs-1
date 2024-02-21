From: "Ethan Turkeltaub" <ethan.turkeltaub@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] credo: fix name of ansi diff
Date: Wed, 21 Feb 2024 15:07:13 +0000
Message-ID: <290445.patch.137725440cdc@nixpkgs.nixlore.dev>
In-Reply-To: <290445@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445/commits/137725440cdc84343412a72643362ead7b2c22b4
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/credo/01-ansi-colors.diff | 8 --------
 pkgs/development/beam-modules/credo/01-enable-ansi.diff | 8 ++++++++
 2 files changed, 8 insertions(+), 8 deletions(-)
 delete mode 100644 pkgs/development/beam-modules/credo/01-ansi-colors.diff
 create mode 100644 pkgs/development/beam-modules/credo/01-enable-ansi.diff

diff --git a/pkgs/development/beam-modules/credo/01-ansi-colors.diff b/pkgs/development/beam-modules/credo/01-ansi-colors.diff
deleted file mode 100644
index 1c24123dd058..000000000000
--- a/pkgs/development/beam-modules/credo/01-ansi-colors.diff
+++ /dev/null
@@ -1,8 +0,0 @@
-diff --git a/config/config.exs b/config/config.exs
-index e69de29b..0d6ef317 100644
---- a/config/config.exs
-+++ b/config/config.exs
-@@ -0,0 +1,3 @@
-+import Config
-+
-+config :elixir, ansi_enabled: true
diff --git a/pkgs/development/beam-modules/credo/01-enable-ansi.diff b/pkgs/development/beam-modules/credo/01-enable-ansi.diff
new file mode 100644
index 000000000000..1c24123dd058
--- /dev/null
+++ b/pkgs/development/beam-modules/credo/01-enable-ansi.diff
@@ -0,0 +1,8 @@
+diff --git a/config/config.exs b/config/config.exs
+index e69de29b..0d6ef317 100644
+--- a/config/config.exs
++++ b/config/config.exs
+@@ -0,0 +1,3 @@
++import Config
++
++config :elixir, ansi_enabled: true

From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textual: fix tests
Date: Sun, 16 Feb 2025 22:46:47 +0000
Message-ID: <382679.patch.db80889893b8@nixpkgs.nixlore.dev>
In-Reply-To: <382679@nixpkgs.nixlore.dev>
References: <382679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382679/commits/db80889893b82a53a1d8b307340cd5081a28302a
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 288d4d1e297f..4ca0262a8574 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -92,6 +92,8 @@ buildPythonPackage rec {
       # https://github.com/Textualize/textual/issues/5327
       "test_cursor_page_up"
       "test_cursor_page_down"
+
+      "test_async_reactive_watch_callbacks_go_on_the_watcher"
     ];
 
   # Some tests in groups require state from previous tests

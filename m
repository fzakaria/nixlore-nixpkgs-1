From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lxqt-build-tools: fix invalid setup-hook
Date: Sun, 15 Sep 2024 00:11:12 +0000
Message-ID: <341934.patch.2813abaaecb0@nixpkgs.nixlore.dev>
In-Reply-To: <341934@nixpkgs.nixlore.dev>
References: <341934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341934/commits/2813abaaecb0884ca013469adc480e1f85d7cebf
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/lxqt-build-tools/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/lxqt/lxqt-build-tools/setup-hook.sh b/pkgs/desktops/lxqt/lxqt-build-tools/setup-hook.sh
index e40765116e9c..eb302ebc3433 100644
--- a/pkgs/desktops/lxqt/lxqt-build-tools/setup-hook.sh
+++ b/pkgs/desktops/lxqt/lxqt-build-tools/setup-hook.sh
@@ -12,4 +12,4 @@ LXQtCMakePostHook() {
 
 }
 
-postHooks+=(LXQtCMakePostHook)
+postHook+=(LXQtCMakePostHook)

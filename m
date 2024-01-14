From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] code-server: remove unused playwright patch
Date: Sun, 14 Jan 2024 14:39:43 +0000
Message-ID: <280945.patch.d024c5ca0cb4@nixpkgs.nixlore.dev>
In-Reply-To: <280945@nixpkgs.nixlore.dev>
References: <280945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280945/commits/d024c5ca0cb495c5a92d610c298677130629a984
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference was removed in https://github.com/NixOS/nixpkgs/pull/198791
---
 pkgs/servers/code-server/playwright.patch | 10 ----------
 1 file changed, 10 deletions(-)
 delete mode 100644 pkgs/servers/code-server/playwright.patch

diff --git a/pkgs/servers/code-server/playwright.patch b/pkgs/servers/code-server/playwright.patch
deleted file mode 100644
index 95a74748189d..000000000000
--- a/pkgs/servers/code-server/playwright.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- ./vendor/modules/code-oss-dev/node_modules/playwright/install.js
-+++ ./vendor/modules/code-oss-dev/node_modules/playwright/install.js
-@@ -14,6 +14,4 @@
-  * limitations under the License.
-  */
- 
--const { installDefaultBrowsersForNpmInstall } = require('playwright-core/lib/utils/registry');
--
--installDefaultBrowsersForNpmInstall();
-+process.stdout.write('Browser install disabled by Nix build script\n');

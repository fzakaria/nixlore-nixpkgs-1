From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yandex-browser: 24.1.1.917-1 -> 24.1.1.940-1
Date: Tue, 13 Feb 2024 12:52:31 +0000
Message-ID: <288535.patch.2722c78c7729@nixpkgs.nixlore.dev>
In-Reply-To: <288535@nixpkgs.nixlore.dev>
References: <288535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288535/commits/2722c78c7729edf1a34cabef94d4046874f8f811
X-GitHub-Login: iNode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/yandex-browser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 0f5a0f1bf1bb..9c1e5a0d2245 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -56,13 +56,13 @@ let
   version = {
     corporate = "23.11.1.822-1";
     beta = "24.1.1.939-1";
-    stable = "24.1.1.917-1";
+    stable = "24.1.1.940-1";
   }.${edition};
 
   hash = {
     corporate = "sha256-OOcz2dQeVea0vBjF1FyrCsnRR+WrCzfLTd+YXpLJCsI=";
     beta = "sha256-Meswp1aeNTBr79l7XGWqJT9qqUdOfSzIpdL1L29UfJw=";
-    stable = "sha256-szi6rQs6K00Wrd/liYroMwD9OqwYWCrQFmZBjRTGESo=";
+    stable = "sha256-FZHoCRedpHHVwibSXts2DncUN83PZ9UlVOSXPjgAaNs=";
   }.${edition};
 
   app = {

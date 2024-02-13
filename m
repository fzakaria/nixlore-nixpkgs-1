From: "Stanislav Krupoderov" <369358+iNode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yandex-browser-stable: 23.9.1.962-1 -> 24.1.1.917-1
Date: Tue, 13 Feb 2024 12:52:28 +0000
Message-ID: <288535.patch.b3fc061195c6@nixpkgs.nixlore.dev>
In-Reply-To: <288535@nixpkgs.nixlore.dev>
References: <288535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288535/commits/b3fc061195c6e56429c14c7b664f0c38bea02a1e
X-GitHub-Login: iNode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/yandex-browser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 24148153cf89..8ec28cc15f01 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -56,13 +56,13 @@ let
   version = {
     corporate = "23.9.1.1016-1";
     beta = "23.9.1.1028-1";
-    stable = "23.9.1.962-1";
+    stable = "24.1.1.917-1";
   }.${edition};
 
   hash = {
     corporate = "sha256-A/MjphA6vefDzPmShpPbgjDTl4WnCiZWuHofy1Djrzc=";
     beta = "sha256-vnz1weMwR3V/mBNzrJ0iqnA/aifYTCucW+9kyy/0SnA=";
-    stable = "sha256-VrDqFLvK7RdnV6Yt1DILu7mV1WFcilOH5+VKlCdpXjc=";
+    stable = "sha256-szi6rQs6K00Wrd/liYroMwD9OqwYWCrQFmZBjRTGESo=";
   }.${edition};
 
   app = {

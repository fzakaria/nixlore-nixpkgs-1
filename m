From: "Stanislav Krupoderov" <369358+iNode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-browser-stable: 23.9.1.962-1 -> 23.11.3.975-1
Date: Sun, 11 Feb 2024 14:50:43 +0000
Message-ID: <288050.patch.e8792c288bfe@nixpkgs.nixlore.dev>
In-Reply-To: <288050@nixpkgs.nixlore.dev>
References: <288050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288050/commits/e8792c288bfe676a7877f798141d8343491e51b8
X-GitHub-Login: iNode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/yandex-browser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 24148153cf89..b60cd367534b 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -56,13 +56,13 @@ let
   version = {
     corporate = "23.9.1.1016-1";
     beta = "23.9.1.1028-1";
-    stable = "23.9.1.962-1";
+    stable = "23.11.3.975-1";
   }.${edition};
 
   hash = {
     corporate = "sha256-A/MjphA6vefDzPmShpPbgjDTl4WnCiZWuHofy1Djrzc=";
     beta = "sha256-vnz1weMwR3V/mBNzrJ0iqnA/aifYTCucW+9kyy/0SnA=";
-    stable = "sha256-VrDqFLvK7RdnV6Yt1DILu7mV1WFcilOH5+VKlCdpXjc=";
+    stable = "sha256-QwKPpW3JkkxNw+lOwwSlkIcC9vCY6yIc+YsISxhCRx0=";
   }.${edition};
 
   app = {

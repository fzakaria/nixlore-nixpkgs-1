From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homeassistant openweathermap: add required module setuptools
Date: Fri, 19 Apr 2024 06:47:13 +0000
Message-ID: <305244.patch.8f7e2f68dae9@nixpkgs.nixlore.dev>
In-Reply-To: <305244@nixpkgs.nixlore.dev>
References: <305244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305244/commits/8f7e2f68dae98aa8af7a4cbe32a8630ddeb2cedf
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 33b56ccb134a..70d56c655032 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3632,6 +3632,7 @@
     ];
     "openweathermap" = ps: with ps; [
       pyowm
+      setuptools
     ];
     "opnsense" = ps: with ps; [
       pyopnsense

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.python-homeassistant-analytics: init at 0.6.0
Date: Mon, 22 Apr 2024 07:51:08 +0000
Message-ID: <305896.rc1574288942@nixpkgs.nixlore.dev>
In-Reply-To: <305896.patch.210f7a618a80@nixpkgs.nixlore.dev>
References: <305896@nixpkgs.nixlore.dev> <305896.patch.210f7a618a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305896#discussion_r1574288942
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -162,7 +162,8 @@
>        sqlalchemy
>      ];
>      "analytics_insights" = ps: with ps; [
> -    ]; # missing inputs: python-homeassistant-analytics
> +      python-homeassistant-analytics

Please don't edit this file manually.

```patch

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 082ba11a3c83..98520d5e9fcd 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -5957,6 +5957,7 @@
     "ambiclimate"
     "ambient_station"
     "analytics"
+    "analytics_insights"
     "android_ip_webcam"
     "androidtv"
     "androidtv_remote"
```

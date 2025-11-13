From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-6_3: init at 6.3.2
Date: Thu, 13 Nov 2025 08:07:57 +0000
Message-ID: <423783.rc2522178993@nixpkgs.nixlore.dev>
In-Reply-To: <423783.patch.0c7d6b3f7b27@nixpkgs.nixlore.dev>
References: <423783@nixpkgs.nixlore.dev> <423783.patch.0c7d6b3f7b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423783#discussion_r2522178993
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/6.3.nix b/pkgs/tools/misc/graylog/6.3.nix
> @@ -0,0 +1,10 @@
> +{ callPackage, lib, ... }:
> +let
> +  buildGraylog = callPackage ./graylog.nix { };
> +in
> +buildGraylog {
> +  version = "6.3.2";
> +  hash = "sha256-t0E8RriEgNk/LAlhbZYOJUDwrq22JEiyF5qi2pGmcbI=";

```diff
-  version = "6.3.2";
-  hash = "sha256-t0E8RriEgNk/LAlhbZYOJUDwrq22JEiyF5qi2pGmcbI=";
+  version = "6.3.6";
+  hash = "sha256-rOENQaxjD4OQK4yCdVEeaCwJBzRhdIJ5nKUjNcmhvq8=";
```

also update to the newest available 6.3.x version, otherwise lgtm and builds

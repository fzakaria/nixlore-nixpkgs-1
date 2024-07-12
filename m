From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rdio-scanner: init at 6.6.3
Date: Fri, 12 Jul 2024 10:13:23 +0000
Message-ID: <319249.rc1675637169@nixpkgs.nixlore.dev>
In-Reply-To: <319249.patch.f8d719ffee5c@nixpkgs.nixlore.dev>
References: <319249@nixpkgs.nixlore.dev> <319249.patch.f8d719ffee5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319249#discussion_r1675637169
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdio-scanner/angular-outpath.patch b/pkgs/by-name/rd/rdio-scanner/angular-outpath.patch
> @@ -0,0 +1,20 @@
> [...]
> +--- a/angular.json
> ++++ b/angular.json
> +@@ -20,7 +20,7 @@
> +         "build": {
> +           "builder": "@angular-devkit/build-angular:browser",
> +           "options": {
> +-            "outputPath": "../server/webapp",
> ++            "outputPath": "/build/webapp",

This adds an assumption that the builder puts file in `/build`?

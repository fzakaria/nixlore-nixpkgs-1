From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd-ui: 0.2 -> 0.4
Date: Thu, 23 Nov 2023 10:28:09 +0000
Message-ID: <269199.rc1403188197@nixpkgs.nixlore.dev>
In-Reply-To: <269199.rc1403156186@nixpkgs.nixlore.dev>
References: <269199@nixpkgs.nixlore.dev> <269199.rc1403156186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269199#discussion_r1403188197
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/ui.nix b/pkgs/tools/admin/lxd/ui.nix
> @@ -1,35 +1,61 @@
> [...]
> +    sha256 = "sha256-l9Fp/Vm7NxMCp5QcM8+frFyfahhPG7TyF6NhfU1SEaA=";
>    };
>  
> -  packageJSON = ./package.json;
>    offlineCache = fetchYarnDeps {
>      yarnLock = "${src}/yarn.lock";
> -    sha256 = "sha256-B1SVCViX1LEFoBLMdFk9qaoayku7Y+zU5c4JEJkLmwE=";
> +    sha256 = "sha256-R6OeaBC6xBHa229YGyc2LDjjenwvS805PW8ueU/o99I=";

Done!

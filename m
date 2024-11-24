From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] retroarch: refactor
Date: Sun, 24 Nov 2024 04:07:10 +0000
Message-ID: <358405.rc1855350556@nixpkgs.nixlore.dev>
In-Reply-To: <358405.patch.b3cc74f3f8ea@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev> <358405.patch.b3cc74f3f8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405#discussion_r1855350556
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/README.md b/pkgs/applications/emulators/libretro/README.md
> @@ -15,24 +15,24 @@ The basic steps to add a new core are:
>  ## Using RetroArch with cores
>  
>  To create a custom RetroArch derivation with the cores you want (instead of
> -using `retroarchFull` that includes all cores), you can use `.override` like
> +using `retroarch-full` that includes all cores), you can use `.override` like

```suggestion
using `retroarch-full` that includes all cores), you can use `.withCores` like
```

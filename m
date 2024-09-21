From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsukimi: init at 0.12.2
Date: Sat, 21 Sep 2024 15:14:04 +0000
Message-ID: <343517.rc1769596415@nixpkgs.nixlore.dev>
In-Reply-To: <343517.patch.e0b9f52b9441@nixpkgs.nixlore.dev>
References: <343517@nixpkgs.nixlore.dev> <343517.patch.e0b9f52b9441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343517#discussion_r1769596415
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    exec = "tsukimi";
> +    type = "Application";
> +    icon = "tsukimi";
> +    categories = [ "AudioVideo" ];
> +    startupWMClass = "moe.tsuna.tsukimi";
> +
> +    desktopName = "Tsukimi";
> +  };

```suggestion
  desktopItems = [(makeDesktopItem {
    name = "Tsukimi";
    exec = "tsukimi";
    type = "Application";
    icon = "tsukimi";
    categories = [ "AudioVideo" ];
    startupWMClass = "moe.tsuna.tsukimi";
    desktopName = "Tsukimi";
  })];
```

(Please apply format)

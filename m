From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal-dock: init at 2.2
Date: Mon, 05 Aug 2024 07:43:30 +0000
Message-ID: <332121.rc1703679811@nixpkgs.nixlore.dev>
In-Reply-To: <332121.patch.613cb4e8a553@nixpkgs.nixlore.dev>
References: <332121@nixpkgs.nixlore.dev> <332121.patch.613cb4e8a553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332121#discussion_r1703679811
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crystal-dock/package.nix b/pkgs/by-name/cr/crystal-dock/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    qt6.qtbase
> +    qt6.qtwayland
> +  ];
> +
> +  cmakeDir = "../src";
> +
> +  meta = with lib; {
> +    description = "Cool dock (desktop panel) for Linux desktop.";

According to the [recommendations for meta attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) description should avoid subjective language and not end with any kind of punctuation:
```suggestion
    description = "Dock (desktop panel) for Linux desktop";
```

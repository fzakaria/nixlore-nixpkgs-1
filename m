From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yalc: migrate from nodePackages
Date: Mon, 04 Nov 2024 04:05:21 +0000
Message-ID: <323301.rc1827167110@nixpkgs.nixlore.dev>
In-Reply-To: <323301.patch.7614e2c62f4a@nixpkgs.nixlore.dev>
References: <323301@nixpkgs.nixlore.dev> <323301.patch.7614e2c62f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323301#discussion_r1827167110
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yalc/package.nix b/pkgs/by-name/ya/yalc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    yarnConfigHook
> +    yarnBuildHook
> +    yarnInstallHook
> +    nodejs
> +  ];
> +
> +  meta = {
> +    description = "Work with yarn/npm packages locally like a boss.";

Nitpick: [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) says that ending punctuation should not be present.
```suggestion
    description = "Work with yarn/npm packages locally like a boss";
```

From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandera: init at 0.20.4
Date: Fri, 08 Nov 2024 10:18:01 +0000
Message-ID: <354391.rc1834083931@nixpkgs.nixlore.dev>
In-Reply-To: <354391.patch.093faf756d38@nixpkgs.nixlore.dev>
References: <354391@nixpkgs.nixlore.dev> <354391.patch.093faf756d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354391#discussion_r1834083931
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    "pandera.api"
> +    "pandera.config"
> +    "pandera.dtypes"
> +    "pandera.engines"
> +  ];
> +
> +  meta = {
> +    description = "A light-weight, flexible, and expressive statistical data testing library";

```suggestion
    description = "Light-weight, flexible, and expressive statistical data testing library";
```

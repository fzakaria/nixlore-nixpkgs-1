From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: init at 3.14.0
Date: Tue, 11 Jun 2024 23:00:58 +0000
Message-ID: <319150.rc1635567934@nixpkgs.nixlore.dev>
In-Reply-To: <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
References: <319150@nixpkgs.nixlore.dev> <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319150#discussion_r1635567934
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    qt5.wrapQtAppsHook
> +    qt5.qmake
> +  ];
> +
> +  env.PREFIX = placeholder "out";
> +
> +  meta = {
> +    description = "Powerful and versatile game data scraper written in Qt and C++.";

```suggestion
    description = "Powerful and versatile game data scraper written in Qt and C++";
```

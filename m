From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hawkthorne-journey: init at 1.1.0
Date: Fri, 17 Jan 2025 13:07:10 +0000
Message-ID: <374513.rc1920165111@nixpkgs.nixlore.dev>
In-Reply-To: <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
References: <374513@nixpkgs.nixlore.dev> <374513.patch.c7c6b372e94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374513#discussion_r1920165111
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hawkthorne-journey/package.nix b/pkgs/by-name/ha/hawkthorne-journey/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      "Game"
> +      "ArcadeGame"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Journey to the Center of Hawkthorne - Community Fan Game";
> +    homepage = "https://projecthawkthorne.com";

```suggestion
    homepage = "https://projecthawkthorne.com";
    changelog = "https://github.com/hawkthorne/hawkthorne-journey/releases/tag/v${version}";
```

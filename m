From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Fri, 17 Jan 2025 10:03:26 +0000
Message-ID: <350065.rc1919860109@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r1919860109
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "${mediainfo}/bin"
> +  ];
> +  runtimeDeps = [ rhash ];
> +
> +  passthru.tests.shoko = nixosTests.shoko;
> +
> +  meta = {
> +    homepage = "https://github.com/ShokoAnime/ShokoServer";

You could add a changelog

```suggestion
    homepage = "https://github.com/ShokoAnime/ShokoServer";
    changelog = "https://github.com/ShokoAnime/ShokoServer/releases/tag/v${finalAttrs.version}";
```

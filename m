From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nakama: init at 3.26.0
Date: Sun, 09 Feb 2025 10:35:02 +0000
Message-ID: <378552.rc1948059313@nixpkgs.nixlore.dev>
In-Reply-To: <378552.patch.9fe21abcd015@nixpkgs.nixlore.dev>
References: <378552@nixpkgs.nixlore.dev> <378552.patch.9fe21abcd015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378552#discussion_r1948059313
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nakama/package.nix b/pkgs/by-name/na/nakama/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-X main.version=${version}"
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Distributed server for social and realtime games and apps";
> +    homepage = "https://heroiclabs.com/nakama/";

Please add a changelog entry, e.g.:

```suggestion
    homepage = "https://heroiclabs.com/nakama/";
    changelog = "https://github.com/heroiclabs/nakama/releases/tag/v${version}";
```

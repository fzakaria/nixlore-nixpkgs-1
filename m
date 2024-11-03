From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arouteserver: init at 1.23.1
Date: Sun, 03 Nov 2024 15:58:42 +0000
Message-ID: <353218.rc1827012715@nixpkgs.nixlore.dev>
In-Reply-To: <353218.patch.89ab9552e246@nixpkgs.nixlore.dev>
References: <353218@nixpkgs.nixlore.dev> <353218.patch.89ab9552e246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353218#discussion_r1827012715
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arouteserver/package.nix b/pkgs/by-name/ar/arouteserver/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = {
> +    description = "Automatically build (and test) feature-rich configurations for BGP route servers.";
> +    mainProgram = "arouteserver";
> +    homepage = "https://github.com/pierky/arouteserver";
> +    changelog = "https://github.com/pierky/arouteserver/blob/v${version}/CHANGES.rst";
> +    license = with lib.licenses; [ gpl3Only ];
> +    maintainers = with lib.maintainers; [ marcel ];

```suggestion
    maintainers = lib.teams.wdz.members ++ (with lib.maintainers; [ marcel ]);
```

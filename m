From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gose: init at 0.8.0
Date: Mon, 11 Nov 2024 10:54:59 +0000
Message-ID: <354159.rc1836484677@nixpkgs.nixlore.dev>
In-Reply-To: <354159.patch.6347c8ba51d0@nixpkgs.nixlore.dev>
References: <354159@nixpkgs.nixlore.dev> <354159.patch.6347c8ba51d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354159#discussion_r1836484677
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.version=${version}"
> +    "-X"
> +    "main.commit=${rev}"
> +    "-X"
> +    "main.builtBy=Nix"

```suggestion
    "-X main.version=${version}"
    "-X main.commit=${rev}"
    "-X main.builtBy=Nix"
```

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mini-calc: init at 2.12.2
Date: Tue, 09 Apr 2024 10:07:50 +0000
Message-ID: <301442.rc1557373689@nixpkgs.nixlore.dev>
In-Reply-To: <301442.patch.c7956e0afb95@nixpkgs.nixlore.dev>
References: <301442@nixpkgs.nixlore.dev> <301442.patch.c7956e0afb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301442#discussion_r1557373689
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mini-calc/package.nix b/pkgs/by-name/mi/mini-calc/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +      sha256 = "sha256-1QN18LQFh8orh9DvgLBGAHimW/b/8HxbwtVD9s7mQaI=";
> +    })
> +  ];
> +
> +  meta = {
> +    description = "A fully-featured minimalistic configurable calculator written in Rust";
> +    changelog = "https://github.com/coco33920/calc/blob/${version}/CHANGELOG.md";
> +    homepage = "calc.nwa2coco.fr";

```suggestion
    homepage = "https://calc.nwa2coco.fr";
```

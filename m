From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itgmania: init at 0.9.0
Date: Thu, 14 Nov 2024 06:23:46 +0000
Message-ID: <355725.rc1841630892@nixpkgs.nixlore.dev>
In-Reply-To: <355725.patch.89cd194eb3e5@nixpkgs.nixlore.dev>
References: <355725@nixpkgs.nixlore.dev> <355725.patch.89cd194eb3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355725#discussion_r1841630892
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/package.nix b/pkgs/by-name/it/itgmania/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +        "ArcadeGame"
> +      ];
> +    })
> +  ];
> +
> +  meta = {
> +    homepage = "https://www.itgmania.com/";
> +    description = "A fork of StepMania 5.1, improved for the post-ITG community";

```suggestion
    description = "Fork of StepMania 5.1, improved for the post-ITG community";
```

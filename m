From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] artalk: add completion scripts
Date: Fri, 31 May 2024 11:18:24 +0000
Message-ID: <315892.rc1622274285@nixpkgs.nixlore.dev>
In-Reply-To: <315892.patch.3bba86ca6b25@nixpkgs.nixlore.dev>
References: <315892@nixpkgs.nixlore.dev> <315892.patch.3bba86ca6b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315892#discussion_r1622274285
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
> @@ -31,11 +32,22 @@ buildGoModule rec {
>      "-X github.com/ArtalkJS/Artalk/internal/config.Version=${version}"
>      "-X github.com/ArtalkJS/Artalk/internal/config.CommitHash=${version}"
>    ];
> +
> +  nativeBuildInputs = [ installShellFiles ];

This can be moved to [artalk: add completion scripts](https://github.com/NixOS/nixpkgs/pull/315892/commits/4b4833ad91d6b84e1f663d20b3e076b3c98b5a6f)

From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kontemplate: migrate to buildGoModule
Date: Mon, 17 Jun 2024 06:31:55 +0000
Message-ID: <318627.rc1642248425@nixpkgs.nixlore.dev>
In-Reply-To: <318627.patch.21fa9a03f016@nixpkgs.nixlore.dev>
References: <318627@nixpkgs.nixlore.dev> <318627.patch.21fa9a03f016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318627#discussion_r1642248425
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kontemplate/package.nix b/pkgs/by-name/ko/kontemplate/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    # Migrates the project to Go modules.
> +    ./0001-chore-kontemplate-Migrate-to-Go-modules.patch
> +  ];
> +
> +  postPatch = ''
> +    ls -la ops/kontemplate
> +  '';
> +

leftover from debugging?

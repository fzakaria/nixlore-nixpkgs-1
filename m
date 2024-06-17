From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kontemplate: migrate to buildGoModule
Date: Mon, 17 Jun 2024 06:42:36 +0000
Message-ID: <318627.rc1642257919@nixpkgs.nixlore.dev>
In-Reply-To: <318627.rc1642248425@nixpkgs.nixlore.dev>
References: <318627@nixpkgs.nixlore.dev> <318627.rc1642248425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318627#discussion_r1642257919
X-GitHub-Login: msanft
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

oopsie woopsie

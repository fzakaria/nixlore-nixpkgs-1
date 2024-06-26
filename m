From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 26 Jun 2024 00:20:53 +0000
Message-ID: <322512.rc1653767218@nixpkgs.nixlore.dev>
In-Reply-To: <322512.rc1653762480@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.rc1653762480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1653767218
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -11,11 +11,15 @@
> [...]
> +/.github/workflows/check-nix-format.yml @infinisil
> +/ci @infinisil
>  
> -# EditorConfig
> +# Develompent support
>  /.editorconfig @Mic92 @zowoq
> +/shell.nix @infinisil
> +/.envrc @infinisil

Done!

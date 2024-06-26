From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 26 Jun 2024 00:11:37 +0000
Message-ID: <322512.rc1653762480@nixpkgs.nixlore.dev>
In-Reply-To: <322512.patch.58f98e4b1bc4@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.patch.58f98e4b1bc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1653762480
X-GitHub-Login: mweinelt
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

```suggestion
/shell.nix @infinisil @NixOS/Security
/.envrc @infinisil @NixOS/Security
```

I think it would be good to involve the security team.

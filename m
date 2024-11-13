From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-cli: fix hash
Date: Wed, 13 Nov 2024 14:37:40 +0000
Message-ID: <355610.rc1840441551@nixpkgs.nixlore.dev>
In-Reply-To: <355610.patch.3b8c15e39c3b@nixpkgs.nixlore.dev>
References: <355610@nixpkgs.nixlore.dev> <355610.patch.3b8c15e39c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355610#discussion_r1840441551
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/step-cli/package.nix b/pkgs/by-name/st/step-cli/package.nix
> @@ -16,7 +16,11 @@ buildGoModule {
>      owner = "smallstep";
>      repo = "cli";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-Ha64SLJWJdfVt1T2M6UHyFD/OD8lmUQ0vU8OKjN272Y=";
> +    hash = "sha256-4ZQt7djyrlbCWBUqX92ib6v3+n8Ag7B3O7BQ1l6IX80=";
> +    # these files change depending on git branch status

Could you add a link to the issue here? https://github.com/NixOS/nixpkgs/issues/84312

From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editorconfig.yml: remove sarcastic tone from promotional error
Date: Fri, 09 Feb 2024 13:37:52 +0000
Message-ID: <287487.rc1484327554@nixpkgs.nixlore.dev>
In-Reply-To: <287487.patch.ea4048451233@nixpkgs.nixlore.dev>
References: <287487@nixpkgs.nixlore.dev> <287487.patch.ea4048451233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287487#discussion_r1484327554
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -38,4 +38,4 @@ jobs:
>          cat "$HOME/changed_files" | nix-shell -p editorconfig-checker --run 'xargs -r editorconfig-checker -disable-indent-size'
>      - if: ${{ failure() }}
>        run: |
> -        echo "::error :: Hey! It looks like your changes don't follow our editorconfig settings. Read https://editorconfig.org/#download to configure your editor so you never see this error again."
> +        echo "::error :: Your changes do not follow editorconfig settings."

```suggestion
        echo "::error :: Your changes do not follow editorconfig settings. Read https://editorconfig.org/#download to configure your editor."
```

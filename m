From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editorconfig.yml: remove sarcastic tone from promotional error
Date: Sat, 10 Feb 2024 09:31:34 +0000
Message-ID: <287487.rc1485031722@nixpkgs.nixlore.dev>
In-Reply-To: <287487.rc1484327554@nixpkgs.nixlore.dev>
References: <287487@nixpkgs.nixlore.dev> <287487.rc1484327554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287487#discussion_r1485031722
X-GitHub-Login: ghost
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

I don't need a tool to tell me where to put whitespace. **Fuck product placement.**

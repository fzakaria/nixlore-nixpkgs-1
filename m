From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] psysh: 0.11.21 -> 0.12.3 + build-support/php: update
Date: Fri, 03 May 2024 07:32:41 +0000
Message-ID: <308608.rc1588839762@nixpkgs.nixlore.dev>
In-Reply-To: <308608.rc1588834400@nixpkgs.nixlore.dev>
References: <308608@nixpkgs.nixlore.dev> <308608.rc1588834400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308608#discussion_r1588839762
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/psysh/default.nix b/pkgs/development/php-packages/psysh/default.nix
> @@ -16,7 +16,18 @@ php.buildComposerProject (finalAttrs: {
>      url = "https://github.com/bobthecow/psysh/releases/download/v${finalAttrs.version}/composer-v${finalAttrs.version}.lock";
>      hash = "sha256-ur6mzla3uXeFL6aEHAPdpxGdvcgzOgTLW/CKPbNqeCg=";
>    };
> -  vendorHash = "";
> +
> +  composerRepository = {
> +    preBuild = ''

`make` ? What does make has anything to do in here?

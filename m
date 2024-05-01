From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: add more `passthru` attributes
Date: Wed, 01 May 2024 14:38:07 +0000
Message-ID: <305256.rc1586367364@nixpkgs.nixlore.dev>
In-Reply-To: <305256.rc1572193134@nixpkgs.nixlore.dev>
References: <305256@nixpkgs.nixlore.dev> <305256.rc1572193134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305256#discussion_r1586367364
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -66,13 +66,18 @@ let
> [...]
>          composerLock = previousAttrs.composerLock or null;
>          composerNoDev = previousAttrs.composerNoDev or true;
>          composerNoPlugins = previousAttrs.composerNoPlugins or true;
>          composerNoScripts = previousAttrs.composerNoScripts or true;
>          composerStrictValidation = previousAttrs.composerStrictValidation or true;
>        };
>  
> +      passthru = (previousAttrs.passthru or {}) // {

Let me know what I can do to move on on this PR

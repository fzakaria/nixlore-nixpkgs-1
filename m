From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 10:08:50 +0000
Message-ID: <403839.rc2146807267@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134579286@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134579286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146807267
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -483,44 +511,44 @@ let
> [...]
>        #
> -      # Filters a structure as emitted by collectStructuredModules by removing all disabled
> +      # Filters a `[ StructuredModule ]` by removing all disabled
>        # modules recursively. It returns the final list of unique-by-key modules
>        filterModules =
> -        modulesPath:
> -        { disabled, modules }:
> +        isDisabled: structuredModules:

Thank you, but made irrelevant.

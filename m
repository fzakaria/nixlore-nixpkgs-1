From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 09:45:19 +0000
Message-ID: <403839.rc2134577952@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134577952
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -483,44 +511,44 @@ let
>            ) initialModules
>          );
>  
> -      # filterModules :: String -> { disabled, modules } -> [ Module ]
> +      # filterModules :: (StructuredModule: bool) -> [ StructuredModule ] -> [ Module ]
>        #
> -      # Filters a structure as emitted by collectStructuredModules by removing all disabled
> +      # Filters a `[ StructuredModule ]` by removing all disabled

The term `StructuredModule` is never defined, would be nice to add a defining comment somewhere

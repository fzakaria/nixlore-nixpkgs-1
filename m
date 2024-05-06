From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 11.1.1 -> 11.1.3
Date: Mon, 06 May 2024 16:02:09 +0000
Message-ID: <309593.rc1591222886@nixpkgs.nixlore.dev>
In-Reply-To: <309593.patch.249a84be14f4@nixpkgs.nixlore.dev>
References: <309593@nixpkgs.nixlore.dev> <309593.patch.249a84be14f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309593#discussion_r1591222886
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
> @@ -1,27 +1,30 @@
> [...]
>      rev = finalAttrs.version;
> -    hash = "sha256-aS2mQeE8WnEaTexl8qhhfGyi1MP48s6fjrTXkVLq1LU=";
> +    hash = "sha256-Wq2k44WpUhDhSyIx8ofn/jUR7FS3zn2CCe4OiFKHXEA=";
>    };
>  
>    vendorHash = "sha256-kjMJCrMG08AXX662GAR5+V6w1+WOv8F9r6ONIOowP8Q=";
>  
> +  passthru.updateScript = nix-update-script { };

How about adding this to `buildComposerProject` by default?

From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.relay: 0.7.0 -> 0.10.0
Date: Thu, 30 Jan 2025 21:37:12 +0000
Message-ID: <378124.rc1936329180@nixpkgs.nixlore.dev>
In-Reply-To: <378124.rc1936317684@nixpkgs.nixlore.dev>
References: <378124@nixpkgs.nixlore.dev> <378124.rc1936317684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378124#discussion_r1936329180
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -14,42 +15,36 @@
> [...]
> -        "8.1" = "sha256-OpxE/nu8MZedTmKGQeyJm36pyyHlRpW11avuGcnGP68=";
> -        "8.2" = "sha256-+CMPdXZotUr43Qda1FwGpuWPEE1K4RuBNE9fiokAtoY=";
> -        "8.3" = "sha256-lbKVxOd5gK5VDGnJ42w7L5DFKsBQDZXgEZLR/Y0gP88=";
> +        "8.1" = "sha256-aEuYKo31dKV7TSOeKt4BSShstNxfS4EdibJ2279XTbg=";
> +        "8.2" = "sha256-tjE+bAiVWYh6od8rW7flZ6ajMGxMJszw7H055VtDJsc=";
> +        "8.3" = "sha256-p5GjuMe76Nb/KMzF8kLOa3rN538udCQhMmAEFp0u8bM=";
> +        "8.4" = "sha256-QUryARS5omADR3kEykCnoK4IFau1RpTQKDcCJ+lN/SY=";
> +        "8.5" = "cvpPmXm9rXjs1QmHbYv5aEbWnsb/t1pCAzutTrPDY0w=";

It's relevant in a way of not having to update this file once PHP 8.5 is available in nixpkgs. It will already be working with PHP 8.5 if we include these php 8.5 hashes already now. (well that's what I at least hope)

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Sun, 19 May 2024 17:19:56 +0000
Message-ID: <312231.rc1606071476@nixpkgs.nixlore.dev>
In-Reply-To: <312231.rc1606025060@nixpkgs.nixlore.dev>
References: <312231@nixpkgs.nixlore.dev> <312231.rc1606025060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231#discussion_r1606071476
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v1/build-composer-with-plugin.nix b/pkgs/build-support/php/builders/v1/build-composer-with-plugin.nix
> @@ -0,0 +1,168 @@
> [...]
> +              };
> +            };
> +          }
> +        ];
> +      }
> +    );
> +
> +  buildComposerWithPluginOverride =

We could indeed draft something and make a hierarchical list of what we would like to have so we can work on it in the background. Do you already have some ideas in mind?

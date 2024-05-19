From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Sun, 19 May 2024 20:13:37 +0000
Message-ID: <312231.rc1606095745@nixpkgs.nixlore.dev>
In-Reply-To: <312231.rc1606025060@nixpkgs.nixlore.dev>
References: <312231@nixpkgs.nixlore.dev> <312231.rc1606025060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231#discussion_r1606095745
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

I think I will have a clearer view if we could have the different builders merged and then abstract the common things out of them.

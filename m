From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Fri, 02 Feb 2024 15:48:47 +0000
Message-ID: <284507.rc1476230208@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1472310145@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1472310145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1476230208
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -28,6 +29,26 @@ in
> [...]
> +            {
> +              "cdiVersion": "0.5.0",
> +              "kind": "nvidia.com/gpu",
> +              "devices": [ ... ],
> +              "containerEdits": [ ... ]
> +            }
> +          ''';
> +        }

Oh, you are right. I'll update the PR.

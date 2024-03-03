From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/homepage-dashboard: support structured config
Date: Sun, 03 Mar 2024 18:09:15 +0000
Message-ID: <291554.rc1510343161@nixpkgs.nixlore.dev>
In-Reply-To: <291554.rc1509659821@nixpkgs.nixlore.dev>
References: <291554@nixpkgs.nixlore.dev> <291554.rc1509659821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291554#discussion_r1510343161
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -25,31 +27,241 @@ in
> [...]
> +              {
> +                "My Third Service" = {
> +                  href = "http://localhost/";
> +                  description = "Homepage is 😎";
> +                };
> +              }
> +            ];
> +          }

Fixed!

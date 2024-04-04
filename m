From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Thu, 04 Apr 2024 18:42:57 +0000
Message-ID: <300917.rc1552242409@nixpkgs.nixlore.dev>
In-Reply-To: <300917.rc1552068686@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.rc1552068686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1552242409
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/crabfit.nix b/nixos/modules/services/web-apps/crabfit.nix
> @@ -0,0 +1,171 @@
> [...]
> +            frontend_url = cfg.frontend.host;
> +          };
> +        '';
> +
> +        description = ''
> +          The patched frontend, using the correct urls for the API and frontend.
> +        '';
> +      };

edited the suggestion :see_no_evil: 
but as I said, I'm fine with having it as is until the other comment is resolved.

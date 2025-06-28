From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 28 Jun 2025 20:01:45 +0000
Message-ID: <416148.rc2173510273@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172083933@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172083933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173510273
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +    flags = {
> +      require_email_verification = false;
> +      disable_signup_without_invite = true;
> +      disable_user_create_org = true;
> +      allow_raw_resources = true;
> +      allow_base_domain_resources = true;
> +    };
> +  };

maybe in 1.5.1, but in 1.3: 

`Error: Invalid configuration file: Validation error: Required at "app.log_level"; Required at "app.save_logs"; Required at "server.external_port"; Required at "server.internal_port"; Required at "server.next_port"; Required at "server.session_cookie_name"; Required at "server.resource_access_token_param"; Required at "server.resource_access_token_headers"; Required at "server.resource_session_request_param"; Required at "traefik"; Required at "gerbil.start_port"; Required at "gerbil.use_subdomain"; Required at "gerbil.subnet_group"; Required at "gerbil.block_size"; Required at "gerbil.site_block_size"; Required at "rate_limits"`

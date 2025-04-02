From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Wed, 02 Apr 2025 08:44:04 +0000
Message-ID: <385040.rc2024366085@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc2006253885@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc2006253885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2024366085
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
> @@ -0,0 +1,262 @@
> [...]
> +          module = "ejabberd_http";
> +          port = ejabberd.ports.http;
> +          request_handlers = {
> +            "/upload" = "mod_http_upload";
> +          };
> +        }
> +      ];
> +    };

Please add these three github comments as comments to the code itself. It's important hints for someone checking out the test code; they shouldn't need to find the PR introducing it to find hints on how to understand it better.

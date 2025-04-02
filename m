From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Wed, 02 Apr 2025 08:43:56 +0000
Message-ID: <385040.rc2024365452@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc2006252524@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc2006252524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2024365452
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
> @@ -0,0 +1,262 @@
> [...]
> +      JID = "${username}@${ejabberd.domain}";
> +      username = "romeo";
> +      password = "juliet";
> +    };
> +  };
> +  # In the future this may be the default setup
> +  # See: https://github.com/NixOS/nixpkgs/pull/312316
> +  ejabberd_config_file =

Please add these three github comments as comments to the code itself. It's important hints for someone checking out the test code; they shouldn't need to find the PR introducing it to find hints on how to understand it better.

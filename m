From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 19:37:01 +0000
Message-ID: <394621.rc2596545594@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2596485715@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2596485715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596545594
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,245 @@
> [...]
> +      description = "Port to listen on.";
> +    };
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "spliit";
> +      description = "User account under which Spliit runs.";
> +    };

Are you sure DynamicUser works for connecting to postgres?

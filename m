From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 12:24:58 +0000
Message-ID: <388939.rc2375612213@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373146843@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373146843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2375612213
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +              type = types.port;
> +              default = 5000;
> +              description = "The default port the web server should listen on unless overriden by the PORT environment variable";
> +            };
> +
> +            default_bind_address = mkOption {
> +              type = types.str;
> +              default = "localhost";

It binds both, @xanderio [raised this question](https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2007492823) and I fixed/checked all services

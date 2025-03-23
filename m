From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sun, 23 Mar 2025 12:25:56 +0000
Message-ID: <392018.rc2009100808@nixpkgs.nixlore.dev>
In-Reply-To: <392018.rc2009076777@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.rc2009076777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2009100808
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,314 @@
> [...]
> +          The address Anubis' metrics server should listen to, see Go's [`net.Listen`](https://pkg.go.dev/net#Listen)
> +          for syntax.
> +
> +          Defaults to Unix domain sockets. To use TCP sockets, set this to a TCP address and BIND_NETWORK to `"tcp"`.
> +        '';
> +        example = "127.0.0.1:8081";
> +        type = types.str;
> +        # this can be disabled but flagenv ignores empty envs, so only possible by setting a flag.

replaced the comment with a snippet in the description and hopefully made clear to the user.

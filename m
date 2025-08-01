From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Fri, 01 Aug 2025 13:07:19 +0000
Message-ID: <416148.rc2247946586@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2247836707@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2247836707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2247946586
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,530 @@
> [...]
> +      base_domain = cfg.baseDomain;
> +      prefer_wildcard_cert = false;
> +    };
> +    server = {
> +      external_port = 3000;
> +      internal_port = 3001;
> +      next_port = 3002;
> +      internal_hostname = "localhost";

yea, good addition.

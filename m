From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Sun, 22 Dec 2024 16:02:18 +0000
Message-ID: <365493.rc1894979818@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1891692272@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1891692272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1894979818
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/fluent-bit.nix b/nixos/modules/services/monitoring/fluent-bit.nix
> @@ -0,0 +1,107 @@
> [...]
> +      default = 5;
> +      description = ''
> +        The grace time in `seconds` as an integer value. The engine loop uses a grace timeout to define the wait time before exiting.
> +
> +        The `service.grace` option in the Fluent Bit configuration should be ≤ this option.
> +      '';
> +      example = 30;
> +    };

Thanks, that's better. :+1:

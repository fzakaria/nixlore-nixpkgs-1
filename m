From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Wed, 26 Feb 2025 00:50:12 +0000
Message-ID: <384730.rc1970740448@nixpkgs.nixlore.dev>
In-Reply-To: <384730.rc1969593685@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.rc1969593685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1970740448
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/common.nix b/nixos/modules/services/web-servers/h2o/common.nix
> @@ -0,0 +1,27 @@
> [...]
> +        "modern"
> +        "intermediate"
> +        "old"
> +      ]
> +    );
> +    default = null;
> +    example = "intermediate";
> +    description = ''

If I were coming to this module knowing nothing about h2o, and just a basic understanding of http and https, I'd be wondering things like:

- "How dangerous is the default behavior here?"
- "Why isn't one of these chosen for me?"
- "Why am I not being forced to pick one of these?"

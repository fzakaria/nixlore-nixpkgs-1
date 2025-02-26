From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Wed, 26 Feb 2025 07:05:44 +0000
Message-ID: <384730.rc1971046096@nixpkgs.nixlore.dev>
In-Reply-To: <384730.patch.b3f93d7292a2@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.patch.b3f93d7292a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1971046096
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/common.nix b/nixos/modules/services/web-servers/h2o/common.nix
> @@ -0,0 +1,46 @@
> [...]
> +    );
> +    default = null;
> +    example = "intermediate";
> +    description = ''
> +      By default, H2O, without prejudice, will use as many TLS versions &
> +      cipher suites as it & the TLS library (OpenSSL) can support. The user is
> +      expected to hone settings for the security of their server. Setting some
> +      constraints is recommended, & if unsure about what TLS settings to use,

This is really wonderful, thank you!

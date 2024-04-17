From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-dnssec-exporter: init
Date: Wed, 17 Apr 2024 19:48:23 +0000
Message-ID: <302375.rc1569426151@nixpkgs.nixlore.dev>
In-Reply-To: <302375.rc1567266855@nixpkgs.nixlore.dev>
References: <302375@nixpkgs.nixlore.dev> <302375.rc1567266855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302375#discussion_r1569426151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "chrj";
> +    repo = "prometheus-dnssec-exporter";
> +    rev = "b638685ed8d5919a88b45e85b3aec702f0fcc393";
> +    hash = "sha256-SGoQKSgTRfSyA65xEZ9P7Z956sLMhB88h3HaXmFywiQ=";
> +  };
> +
> +  vendorHash = "sha256-u7X8v7h1aL8B1el4jFzGRKHvnaK+Rz0OCitaC6xgyjw=";
> +

That's the default https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L34

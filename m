From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Thu, 19 Jun 2025 11:23:00 +0000
Message-ID: <417959.rc2156765369@nixpkgs.nixlore.dev>
In-Reply-To: <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2156765369
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-jJD8sRTiJ4UGouc3KFgdgpjL7AQuU4wdxIaLqd/bih4=";
> +  };
> +
> +  vendorHash = "sha256-8WHfXLcpYI2TlXOgjwcuJW61ftTHQEDP0Wc5XZ8ZsCQ=";
> +
> +  ldflags = [
> +    "-X main.Version=${version}"
> +  ];

I'd also add `-s` and `-w` here, if there is no good reason for omiting them.

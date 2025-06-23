From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: init at 0.4.9
Date: Mon, 23 Jun 2025 04:55:25 +0000
Message-ID: <418057.rc2160714714@nixpkgs.nixlore.dev>
In-Reply-To: <418057.rc2160707946@nixpkgs.nixlore.dev>
References: <418057@nixpkgs.nixlore.dev> <418057.rc2160707946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418057#discussion_r2160714714
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  # Tests relies on the presence of network
> +  doCheck = false;
> +  cargoBuildFlags = [ "--package tombi-cli" ];
> +  cargoHash = "sha256-cVj0dL9vGVm3WPQ5IA2LDxDLHia5T+pLi6rTQxAqoC4=";
> +
> +  preBuild = ''

Thank you!

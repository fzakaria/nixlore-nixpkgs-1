From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lockbook: init at 0.9.15
Date: Tue, 26 Nov 2024 18:49:08 +0000
Message-ID: <358794.rc1859076855@nixpkgs.nixlore.dev>
In-Reply-To: <358794.rc1857319555@nixpkgs.nixlore.dev>
References: <358794@nixpkgs.nixlore.dev> <358794.rc1857319555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358794#discussion_r1859076855
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  doCheck = false;
> +  cargoBuildFlags = [
> +    "--package"
> +    "lockbook-cli"
> +  ];
> +
> +  # Optional: Declare metadata

(force pushed: 9f5964343e3f21f486af3c42eb598a106f7cb543)

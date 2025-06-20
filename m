From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Fri, 20 Jun 2025 07:35:07 +0000
Message-ID: <417959.rc2158253574@nixpkgs.nixlore.dev>
In-Reply-To: <417959.rc2156670071@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.rc2156670071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2158253574
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  modRoot = "foxglove";
> +
> +  doCheck = false;

Thank you for looking into this: I've adapted the suggested changes and pushed them.

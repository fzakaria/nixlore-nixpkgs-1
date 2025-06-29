From: "x71c9" <x71c9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atar: init at 0.1.25
Date: Sun, 29 Jun 2025 17:07:40 +0000
Message-ID: <420955.rc2173832026@nixpkgs.nixlore.dev>
In-Reply-To: <420955.rc2173826332@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev> <420955.rc2173826332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955#discussion_r2173832026
X-GitHub-Login: x71c9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-6q+0YQeY38tVQdnJw3x80binLw4dLQNGNMX0PH/+KjA=";
> +
> +  meta = {
> +    description = "Ephemeral Terraform runner that applies a configuration on start, displays output variables, and automatically destroys all resources on exit or failure";
> +    homepage = "https://github.com/x71c9/atar";
> +    license = licenses.mit;

Yes, I just saw it. I thought I run `nix fmt && nix build .#atar` but apparently just before this edit. It should be good now, finally.

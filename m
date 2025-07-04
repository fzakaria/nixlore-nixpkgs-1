From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bevy-cli, bevy]: init at 0-unstable-cli-v0.1.0-alpha.1
Date: Fri, 04 Jul 2025 09:49:17 +0000
Message-ID: <411755.rc2184896614@nixpkgs.nixlore.dev>
In-Reply-To: <411755.rc2184296925@nixpkgs.nixlore.dev>
References: <411755@nixpkgs.nixlore.dev> <411755.rc2184296925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411755#discussion_r2184896614
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy-cli/package.nix b/pkgs/by-name/be/bevy-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  # Skip tests that require WebAssembly compilation in the build environment
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Bevy CLI tool and linter";
> +    homepage = "https://github.com/TheBevyFlock/bevy_cli";

That's simply wrong. At the moment, it's impossible to identify a pattern in the changelogs.

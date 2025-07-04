From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bevy-cli, bevy]: init at 0-unstable-cli-v0.1.0-alpha.1
Date: Fri, 04 Jul 2025 04:16:47 +0000
Message-ID: <411755.rc2184296925@nixpkgs.nixlore.dev>
In-Reply-To: <411755.patch.b969e24ae947@nixpkgs.nixlore.dev>
References: <411755@nixpkgs.nixlore.dev> <411755.patch.b969e24ae947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411755#discussion_r2184296925
X-GitHub-Login: iamanaws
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

add changelog

```suggestion
    homepage = "https://github.com/TheBevyFlock/bevy_cli";
    changelog = "https://github.com/TheBevyFlock/bevy_cli/releases/tag/cli-v${version}";
```

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.semver: init at 0.11.4
Date: Mon, 05 May 2025 00:18:18 +0000
Message-ID: <404014.rc2072753153@nixpkgs.nixlore.dev>
In-Reply-To: <404014.patch.0e3a1d3cae37@nixpkgs.nixlore.dev>
References: <404014@nixpkgs.nixlore.dev> <404014.patch.0e3a1d3cae37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404014#discussion_r2072753153
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/semver.nix b/pkgs/shells/nushell/plugins/semver.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoHash = "sha256-oPP4lwXe4jJLfTjUWfaHxQX6CfHbXO5DajyK4r/l6bo=";
> +
> +  passthru.update-script = nix-update-script { };
> +
> +  meta = {
> +    description = "A nushell plugin to work with semver versions";
> +    homepage = "https://github.com/abusch/nu_plugin_semver";
> +    changelog = "https://github.com/abusch/nu_plugin_semver/blob/${src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/abusch/nu_plugin_semver/blob/${src.tag}/CHANGELOG.md";
```

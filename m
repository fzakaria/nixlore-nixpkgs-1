From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.semver: init at 0.11.4
Date: Thu, 15 May 2025 00:20:38 +0000
Message-ID: <404014.rc2089935877@nixpkgs.nixlore.dev>
In-Reply-To: <404014.rc2089357398@nixpkgs.nixlore.dev>
References: <404014@nixpkgs.nixlore.dev> <404014.rc2089357398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404014#discussion_r2089935877
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/semver.nix b/pkgs/shells/nushell/plugins/semver.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    description = "A nushell plugin to work with semver versions";
> +    homepage = "https://github.com/abusch/nu_plugin_semver";
> +    changelog = "https://github.com/abusch/nu_plugin_semver/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ koffydrop ];
> +    mainProgram = "nu_plugin_semver";
> +    platforms = lib.platforms.linux;

If you can confirm it works I'd be happy to update it!

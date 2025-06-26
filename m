From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.plot: init at 0.103.0-unstable-2025-06-11
Date: Thu, 26 Jun 2025 11:41:18 +0000
Message-ID: <420202.rc2168865365@nixpkgs.nixlore.dev>
In-Reply-To: <420202.patch.49f5a9e80966@nixpkgs.nixlore.dev>
References: <420202@nixpkgs.nixlore.dev> <420202.patch.49f5a9e80966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420202#discussion_r2168865365
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/plot.nix b/pkgs/shells/nushell/plugins/plot.nix
> @@ -0,0 +1,55 @@
> [...]
> +  runCommand,
> +  nushell,
> +  plot,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "nu_plugin_plot";
> +  version = "0-unstable-2025-06-11";

```suggestion
  version = "0.103.0-unstable-2025-06-11";
```
You can use a version from the manifest (but it was set earlier, hence stays unstable suffix)

From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nushellPlugins.hcl: init at 0.100.0
Date: Sun, 24 Nov 2024 06:46:36 +0000
Message-ID: <358184.rc1855378332@nixpkgs.nixlore.dev>
In-Reply-To: <358184.rc1855293784@nixpkgs.nixlore.dev>
References: <358184@nixpkgs.nixlore.dev> <358184.rc1855293784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358184#discussion_r1855378332
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -0,0 +1,42 @@
> [...]
> +  IOKit,
> +  CoreFoundation,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nu_plugin_hcl";
> +  version = "0.100.0";

I try to keep the version number in sync with nushell's own so that it's immediately obvious whether given plugin version is compatible with current nushell

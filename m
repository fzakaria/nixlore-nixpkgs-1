From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.file: init at 0.16.0
Date: Fri, 27 Jun 2025 21:46:19 +0000
Message-ID: <420247.rc2172909555@nixpkgs.nixlore.dev>
In-Reply-To: <420247.patch.6901f61c61bf@nixpkgs.nixlore.dev>
References: <420247@nixpkgs.nixlore.dev> <420247.patch.6901f61c61bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420247#discussion_r2172909555
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/file.nix b/pkgs/shells/nushell/plugins/file.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fdncred";
> +    repo = "nu_plugin_file";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-n/E7CpRLZvg+NWI+n3VzE+qrTKrpBbFNfSsHZEqRNiU=";
> +  };
> +
> +  useFetchCargoVendor = true;

nit: this is the default nowadays, not needed anymore

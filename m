From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 24 Jul 2025 07:46:17 +0000
Message-ID: <416148.rc2227714196@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2227714196
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,529 @@
> [...]
> +      enable = lib.mkEnableOption "Pangolin reverse proxy server";
> +      package = lib.mkPackageOption pkgs "fosrl-pangolin" { };
> +
> +      settings = lib.mkOption {
> +        inherit (format) type;
> +        default = { };
> +        description = ''
> +          Additional attributes to be merged with the configuration options and written to Pangolin's config.yml file.

```suggestion
          Additional attributes to be merged with the configuration options and written to Pangolin's `config.yml` file.
```

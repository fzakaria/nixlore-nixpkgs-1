From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Thu, 27 Mar 2025 16:31:24 +0000
Message-ID: <385587.rc2017070157@nixpkgs.nixlore.dev>
In-Reply-To: <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2017070157
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/strfry.nix b/nixos/modules/services/web-apps/strfry.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "strfry" { };
> +
> +    settings = lib.mkOption {
> +      type = settingsFormat.type;
> +      default = defaultSettings;
> +      apply = lib.recursiveUpdate defaultSettings;
> +      description = "Environment variables to set for the Strfry service. See https://github.com/hoytech/strfry for documentation.";

There're no environment variables involved here.
```suggestion
      description = "Configuration options to set for the Strfry service. See https://github.com/hoytech/strfry for documentation.";
```

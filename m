From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rush: init module
Date: Wed, 16 Apr 2025 18:32:27 +0000
Message-ID: <398463.rc2047497344@nixpkgs.nixlore.dev>
In-Reply-To: <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
References: <398463@nixpkgs.nixlore.dev> <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398463#discussion_r2047497344
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rush.nix b/nixos/modules/programs/rush.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +          A legacy `/etc/rush.rc` file is required for versions < 2.0, but this file will **not** be created automatically by this module.
> +
> +          To remove this warning:
> +            - Either upgrade to GNU Rush 2.0 or newer, **or**
> +            - Manually provide a valid `/etc/rush.rc` file via `environment.etc."rush.rc"` in your configuration.
> +        '';
> +      })

Do we need this whole section, if we already ship rush 2.4 on 24.11 and unstable?

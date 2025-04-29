From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Tue, 29 Apr 2025 17:00:30 +0000
Message-ID: <303669.rc2066979431@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc2066134106@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc2066134106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r2066979431
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -2,59 +2,157 @@
> [...]
> +        maintainers = builtins.attrValues {
> +          inherit (maintainers) FirelightFlagboy twey kovirobi;
> +        };
> +        license = licenses.gpl2Plus;
> +      };
>      };
>  }
>  // lib.optionalAttrs config.allowAliases {

Since a stable version for `plover.dev` should we also set it to `plover.stable`?

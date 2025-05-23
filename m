From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andcli: init at 2.1.3
Date: Fri, 23 May 2025 17:22:29 +0000
Message-ID: <404465.rc2105084657@nixpkgs.nixlore.dev>
In-Reply-To: <404465.rc2104557694@nixpkgs.nixlore.dev>
References: <404465@nixpkgs.nixlore.dev> <404465.rc2104557694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404465#discussion_r2105084657
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/andcli/package.nix b/pkgs/by-name/an/andcli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "tjblackheart";
> +    repo = "andcli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MfhChaowSkCggeyubYdlcmU3+dd+yXlVrgdr85xjlI8=";
> +  };
> +
> +  vendorHash = "sha256-C5XW3nxTUjcH6YaFYSxuKdtMF5SvrbOjErWIQXNwSJA=";
> +

Okay. Can you add a comment indicating `versionCheckHook` doesn't work, so someone won't bother refactoring it?

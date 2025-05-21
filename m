From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dix: init at 1.0.0
Date: Wed, 21 May 2025 14:39:34 +0000
Message-ID: <409440.rc2100473008@nixpkgs.nixlore.dev>
In-Reply-To: <409440.patch.1c35b30210a7@nixpkgs.nixlore.dev>
References: <409440@nixpkgs.nixlore.dev> <409440.patch.1c35b30210a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409440#discussion_r2100473008
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "dix";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-vfU5ZDf/IZfmQmv9QJUin9mgMYUT77C3rWfibIIr/Yo=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-ktnYXl1a+QBvo7Ou9nRsANauDcvEnYiH2Dyw5zO4Idw=";
> +

Add versionCheckHook

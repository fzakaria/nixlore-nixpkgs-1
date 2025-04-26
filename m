From: "asauzeau" <asauzeau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet: init at 4.67.1
Date: Sat, 26 Apr 2025 21:04:35 +0000
Message-ID: <402092.rc2061611697@nixpkgs.nixlore.dev>
In-Reply-To: <402092.rc2061575573@nixpkgs.nixlore.dev>
References: <402092@nixpkgs.nixlore.dev> <402092.rc2061575573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402092#discussion_r2061611697
X-GitHub-Login: asauzeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-X github.com/fleetdm/fleet/v4/server/version.version=${finalAttrs.version}"
> +  ];
> +
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  nativeInstallCheckInputs = [

Ooops. The same goes for doCheck i suppose.

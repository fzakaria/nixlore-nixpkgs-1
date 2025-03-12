From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Wed, 12 Mar 2025 09:59:54 +0000
Message-ID: <387888.rc1991100602@nixpkgs.nixlore.dev>
In-Reply-To: <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1991100602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    changelog = "https://github.com/BitBoxSwiss/bitbox-bridge/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      izelnakri
> +      tensor5
> +    ];
> +    mainProgram = "bitbox-bridge";
> +    platforms = with lib.platforms; darwin ++ linux;

So basically Unix or the default for buildRustPackage, so could be omited.

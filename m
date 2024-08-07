From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Wed, 07 Aug 2024 16:35:41 +0000
Message-ID: <331862.rc1707409860@nixpkgs.nixlore.dev>
In-Reply-To: <331862.patch.fce0006a278d@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.patch.fce0006a278d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1707409860
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +        base_url = "https://github.com/gitkraken/gk-cli/releases/download/v${finalAttrs.version}/gk_${finalAttrs.version}_";
> +      in
> +      {
> +        armv6l-linux = fetchzip {
> +          url = "${base_url}Linux_arm.zip";
> +          hash = "sha256-8d3kzccSw9KszZoTjMNIExQOols/sDQprlqVojk1Eec=";
> +          stripRoot = false;
> +        };

I asked which type of ARM it is

The answer is ARMv6 https://github.com/gitkraken/gk-cli/issues/61#issuecomment-2273836042

So i added it

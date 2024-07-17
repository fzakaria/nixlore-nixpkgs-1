From: "21CSM" <21CSM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.fill-labs.dependi: init at 0.7.2
Date: Wed, 17 Jul 2024 22:16:18 +0000
Message-ID: <327812.rc1681830818@nixpkgs.nixlore.dev>
In-Reply-To: <327812.rc1681299872@nixpkgs.nixlore.dev>
References: <327812@nixpkgs.nixlore.dev> <327812.rc1681299872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327812#discussion_r1681830818
X-GitHub-Login: 21CSM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1814,6 +1814,23 @@ let
>          };
>        };
>  
> +      fill-labs.dependi = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "dependi";
> +          publisher = "fill-labs";
> +          version = "0.7.1";

Thanks, I have updated the PR. Let me know if anything needs to be modified.

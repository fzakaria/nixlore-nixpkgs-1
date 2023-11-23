From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leaf: init at 0.1.0
Date: Thu, 23 Nov 2023 05:34:07 +0000
Message-ID: <269266.rc1402931943@nixpkgs.nixlore.dev>
In-Reply-To: <269266.rc1402900540@nixpkgs.nixlore.dev>
References: <269266@nixpkgs.nixlore.dev> <269266.rc1402900540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269266#discussion_r1402931943
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leaf/package.nix b/pkgs/by-name/le/leaf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];
> +
> +  meta = with lib; {
> +    description = "Leaf - a simple system fetch written in rust";

Yeah, I just used nix-init and didn't think about it

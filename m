From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-preview: 0.9.2 -> 0.10.5
Date: Tue, 16 Jan 2024 08:47:02 +0000
Message-ID: <281245.rc1453098142@nixpkgs.nixlore.dev>
In-Reply-To: <281245.patch.d9097c0a2b8d@nixpkgs.nixlore.dev>
References: <281245@nixpkgs.nixlore.dev> <281245.patch.d9097c0a2b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281245#discussion_r1453098142
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-preview/package.nix b/pkgs/by-name/ty/typst-preview/package.nix
> @@ -50,29 +44,46 @@ let
> [...]
> +      "typst-ts-compiler-0.4.2-rc5" = "sha256-fhwTaAK19Nb7AKNJ9QBZgK1MO7g7s5AdSDqaBjLxT3w=";
>      };
>    };
>  
> -  nativeBuildInputs = [
> -    pkg-config
> -  ];
> +  nativeBuildInputs = [ pkg-config ];

Can you please revert this change?

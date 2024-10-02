From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticoresearch: 6.2.12 -> 6.3.6
Date: Wed, 02 Oct 2024 10:16:20 +0000
Message-ID: <345904.rc1784258173@nixpkgs.nixlore.dev>
In-Reply-To: <345904.patch.108dda96567d@nixpkgs.nixlore.dev>
References: <345904@nixpkgs.nixlore.dev> <345904.patch.108dda96567d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345904#discussion_r1784258173
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
> @@ -51,16 +51,51 @@ let
> [...]
> +      owner = "manticoresoftware";
> +      repo = "xxHash";
> +      rev = "72997b0070a031c063f86a308aec77ae742706d3";
> +      hash = "sha256-QAIxZeMiohm/BYyO0f70En6GOv7t3yLH2pJfkUek7Js=";
> +    };
> +
> +    nativeBuildInputs = [ cmake ];
> +  };

can you add meta here

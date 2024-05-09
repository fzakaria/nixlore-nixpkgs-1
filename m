From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mindustry category fix
Date: Thu, 09 May 2024 00:12:49 +0000
Message-ID: <310231.rc1594826128@nixpkgs.nixlore.dev>
In-Reply-To: <310231.r2046950256@nixpkgs.nixlore.dev>
References: <310231@nixpkgs.nixlore.dev> <310231.r2046950256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310231#discussion_r1594826128
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8659,6 +8659,11 @@
>        fingerprint = "F5B2 BE1B 9AAD 98FE 2916  5597 3665 FFF7 9D38 7BAA";
>      }];
>    };
> +  importantblimp = {
> +    github = "importantblimp";
> +    githubId = 20533356;
> +    name = "GY";
> +  };

You only need to add yourself in the maintainer list
if you do add yourself in to the package `meta.maintainers` list

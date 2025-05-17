From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/nix: 2.24 -> ...
Date: Sat, 17 May 2025 08:36:11 +0000
Message-ID: <404589.rc2094059313@nixpkgs.nixlore.dev>
In-Reply-To: <404589.rc2083451928@nixpkgs.nixlore.dev>
References: <404589@nixpkgs.nixlore.dev> <404589.rc2083451928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404589#discussion_r2094059313
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -30,7 +30,7 @@ let
>        );
>      };
>  
> -  nix = nixVersions.nix_2_24;
> +  nix = nixVersions.nix_2_28;

Makes sense.

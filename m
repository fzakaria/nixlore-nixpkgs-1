From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 16:27:43 +0000
Message-ID: <317959.rc1631446985@nixpkgs.nixlore.dev>
In-Reply-To: <317959.patch.fd6ca8d0f59a@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.patch.fd6ca8d0f59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1631446985
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/freac/default.nix b/pkgs/applications/audio/freac/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    description = "The fre:ac audio converter project";
> +    description = "Fre:ac audio converter project";

```suggestion
    description = "fre:ac audio converter project";
```

This name is never capitalized on their website, so I wouldn't do it here, either. This seems to be a case where the definite article is actually an improvement.

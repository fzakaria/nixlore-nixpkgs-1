From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.interpolation: fixed build
Date: Sat, 04 May 2024 12:35:00 +0000
Message-ID: <307789.rc1589978739@nixpkgs.nixlore.dev>
In-Reply-To: <307789.patch.e34b454848f9@nixpkgs.nixlore.dev>
References: <307789@nixpkgs.nixlore.dev> <307789.patch.e34b454848f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307789#discussion_r1589978739
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -588,6 +589,7 @@ let
>      jqr = [ pkgs.jq.lib ];
>      kza = [ pkgs.pkg-config ];
>      igraph = with pkgs; [ gmp libxml2.dev glpk ];
> +    interpolation = with pkgs; [ gmp ];

```suggestion
    interpolation = [ pkgs.gmp ];
```

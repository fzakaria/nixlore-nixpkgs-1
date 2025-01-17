From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 2.13.5 -> 2.14.4
Date: Fri, 17 Jan 2025 23:23:31 +0000
Message-ID: <374655.rc1920867571@nixpkgs.nixlore.dev>
In-Reply-To: <374655.patch.34f826a66c38@nixpkgs.nixlore.dev>
References: <374655@nixpkgs.nixlore.dev> <374655.patch.34f826a66c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374655#discussion_r1920867571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -47,15 +45,19 @@ let
> [...]
>            inherit version;
>            src = src.override {
>              tag = version;
> -            hash = "sha256-GvYdExkNuySrg8ERnWOJxucFe5HVdPAcHfRNeqiVS7M=";
> +            hash = "sha256-IgadrtOQt3oY2U/+JWBs5v97aaWz5oinz5QUdGXBqO4=";
>            };
>  
>            nativeCheckInputs = nativeCheckInputs ++ [ prev.fido2 ];

Please expand the optional-dependencies with fido2

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try to fix ca-derivations firefox
Date: Wed, 20 Mar 2024 14:55:36 +0000
Message-ID: <297466.rc1532234576@nixpkgs.nixlore.dev>
In-Reply-To: <297466.patch.306be6af9fc0@nixpkgs.nixlore.dev>
References: <297466@nixpkgs.nixlore.dev> <297466.patch.306be6af9fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297466#discussion_r1532234576
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -238,7 +239,7 @@ let
>                };
>              }));
>  
> -      nativeBuildInputs = [ makeWrapper lndir jq ];
> +      nativeBuildInputs = [ makeWrapper lndir jq removeReferencesTo];

```suggestion
      nativeBuildInputs = [ makeWrapper lndir jq removeReferencesTo ];
```

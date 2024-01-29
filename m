From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fahclient: 8.1.18 -> 8.3.1
Date: Mon, 29 Jan 2024 08:02:45 +0000
Message-ID: <281830.rc1469201701@nixpkgs.nixlore.dev>
In-Reply-To: <281830.patch.c29cd49821ea@nixpkgs.nixlore.dev>
References: <281830@nixpkgs.nixlore.dev> <281830.patch.c29cd49821ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281830#discussion_r1469201701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
> @@ -45,14 +45,16 @@ let
>      installPhase = ''
>        runHook preInstall
>  
> -      mkdir -p $out/{bin,share/applications,share/feh-client}
> +      mkdir -p $out/{bin,share/feh-client}

```suggestion
      mkdir -p $out/{bin,share/applications}
```
`$out/share/feh-client` is empty

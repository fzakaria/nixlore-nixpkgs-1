From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxclocker: 1.4.0 -> 1.5.0
Date: Wed, 31 Jan 2024 01:06:28 +0000
Message-ID: <284535.rc1472185993@nixpkgs.nixlore.dev>
In-Reply-To: <284535.patch.284ed7b9144f@nixpkgs.nixlore.dev>
References: <284535@nixpkgs.nixlore.dev> <284535.patch.284ed7b9144f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284535#discussion_r1472185993
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuxclocker/default.nix b/pkgs/applications/misc/tuxclocker/default.nix
> @@ -56,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dplugins=false"
>    ];
>  
> +  passthru.tests = tuxclocker-without-unfree;

```suggestion
  passthru.tests = {
    inherit tuxclocker-without-unfree;
  };
```

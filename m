From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: add darwin support
Date: Tue, 14 Nov 2023 07:41:32 +0000
Message-ID: <267141.rc1392118239@nixpkgs.nixlore.dev>
In-Reply-To: <267141.patch.e680a2542810@nixpkgs.nixlore.dev>
References: <267141@nixpkgs.nixlore.dev> <267141.patch.e680a2542810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267141#discussion_r1392118239
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
> @@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
>      zlib
>    ];
>  
> +  preFixup = lib.optionalString stdenv.isDarwin ''

```suggestion
  postInstall = lib.optionalString stdenv.isDarwin ''
```

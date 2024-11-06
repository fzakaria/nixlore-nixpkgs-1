From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacparser: add darwin support
Date: Wed, 06 Nov 2024 14:20:43 +0000
Message-ID: <347951.rc1831101803@nixpkgs.nixlore.dev>
In-Reply-To: <347951.rc1825906376@nixpkgs.nixlore.dev>
References: <347951@nixpkgs.nixlore.dev> <347951.rc1825906376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347951#discussion_r1831101803
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacparser/package.nix b/pkgs/by-name/pa/pacparser/package.nix
> @@ -19,14 +24,19 @@ stdenv.mkDerivation rec {
>      cd src
>    '';
>  
> +  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ System ]);

```suggestion
```

Should not be needed now.

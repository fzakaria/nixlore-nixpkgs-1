From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Wed, 25 Oct 2023 23:45:17 +0000
Message-ID: <261150.rc1372422809@nixpkgs.nixlore.dev>
In-Reply-To: <261150.patch.b3858cb6b8da@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev> <261150.patch.b3858cb6b8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#discussion_r1372422809
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -26,7 +27,7 @@ stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [ wrapQtAppsHook cmake ninja pkg-config ];

```suggestion
  nativeBuildInputs = [ wrapQtAppsHook cmake ninja pkg-config python.pkgs.pythonImportsCheckPhase ];
```

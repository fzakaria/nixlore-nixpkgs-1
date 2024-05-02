From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yofi: init at 0.2.2
Date: Thu, 02 May 2024 21:48:46 +0000
Message-ID: <308481.rc1588457621@nixpkgs.nixlore.dev>
In-Reply-To: <308481.patch.7147b6bc2744@nixpkgs.nixlore.dev>
References: <308481@nixpkgs.nixlore.dev> <308481.patch.7147b6bc2744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308481#discussion_r1588457621
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yofi/package.nix b/pkgs/by-name/yo/yofi/package.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, autoPatchelfHook
> +, fontconfig
> +, libxkbcommon
> +, pkg-config
> +, ...

```suggestion
```
`...` is unnecessary when a package is called with `callPackage` as it will only populate the necessary fields anyway

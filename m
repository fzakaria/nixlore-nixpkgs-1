From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iina: add wrapper for iina-cli
Date: Wed, 03 Jan 2024 01:17:00 +0000
Message-ID: <278174.rc1439993060@nixpkgs.nixlore.dev>
In-Reply-To: <278174.patch.0397122a6194@nixpkgs.nixlore.dev>
References: <278174@nixpkgs.nixlore.dev> <278174.patch.0397122a6194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278174#discussion_r1439993060
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/iina/default.nix b/pkgs/applications/video/iina/default.nix
> @@ -19,8 +19,10 @@ stdenv.mkDerivation rec {
>    sourceRoot = "IINA.app";
>  
>    installPhase = ''
> +    mkdir -p "$out/bin"

```suggestion
    mkdir -p $out/{bin,Applications/IINA.app}
```

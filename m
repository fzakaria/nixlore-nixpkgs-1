From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update mblock-mlink sha256 hash
Date: Sun, 08 Sep 2024 16:20:54 +0000
Message-ID: <339131.rc1749284078@nixpkgs.nixlore.dev>
In-Reply-To: <339131.r2288566826@nixpkgs.nixlore.dev>
References: <339131@nixpkgs.nixlore.dev> <339131.r2288566826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339131#discussion_r1749284078
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mblock-mlink/default.nix b/pkgs/development/tools/mblock-mlink/default.nix
> @@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://dl.makeblock.com/mblock5/linux/mLink-${version}-amd64.deb";
> -    sha256 = "sha256-KLxj81ZjbEvhhaz0seNB4WXX5ybeZ7/WcT1dGfdWle0=";
> +    sha256 = "sha256-vwIzotvplkE8gjQe25bEqTF/3N3WK7weqGmbK/HAyVA=";

```suggestion
    hash = "sha256-vwIzotvplkE8gjQe25bEqTF/3N3WK7weqGmbK/HAyVA=";
```

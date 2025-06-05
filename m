From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ezstream: 0.6.0 -> 1.0.2
Date: Thu, 05 Jun 2025 02:46:32 +0000
Message-ID: <414113.rc2127835037@nixpkgs.nixlore.dev>
In-Reply-To: <414113.patch.e38b81803841@nixpkgs.nixlore.dev>
References: <414113@nixpkgs.nixlore.dev> <414113.patch.e38b81803841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414113#discussion_r2127835037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/ezstream/package.nix b/pkgs/by-name/ez/ezstream/package.nix
> @@ -11,14 +12,15 @@
> [...]
>    pname = "ezstream";
> -  version = "0.6.0";
> +  version = "1.0.2";
>  
>    src = fetchurl {
>      url = "https://ftp.osuosl.org/pub/xiph/releases/ezstream/${pname}-${version}.tar.gz";
> -    sha256 = "f86eb8163b470c3acbc182b42406f08313f85187bd9017afb8b79b02f03635c9";
> +    sha256 = "11de897f455a95ba58546bdcd40a95d3bda69866ec5f7879a83b024126c54c2a";

```suggestion
    hash = "sha256-Ed6Jf0ValbpYVGvc1AqV072mmGbsX3h5qDsCQSbFTCo=";
```

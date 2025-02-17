From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shen-sbcl: 3.0.3 -> 39.1
Date: Mon, 17 Feb 2025 14:01:20 +0000
Message-ID: <380807.rc1958290853@nixpkgs.nixlore.dev>
In-Reply-To: <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev> <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807#discussion_r1958290853
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
> @@ -1,43 +1,36 @@
> [...]
> -  version = "3.0.3";
> -
> -  src = fetchurl {
> -    url = "https://github.com/Shen-Language/shen-cl/releases/download/v${version}/shen-cl-v${version}-sources.tar.gz";
> -    sha256 = "0mc10jlrxqi337m6ngwbr547zi4qgk69g1flz5dsddjy5x41j0yz";
> -  };
> -
> +  version = "0-${kernel-version}";

```suggestion
  version = "39.1";
```
I think a raw string for `version` is preferred, and that `39.1` would be preferable over `0-S39.1`

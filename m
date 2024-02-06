From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Tue, 06 Feb 2024 13:11:16 +0000
Message-ID: <286284.rc1479757050@nixpkgs.nixlore.dev>
In-Reply-To: <286284.patch.fb5603461839@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.patch.fb5603461839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1479757050
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  inherit (lib) getAttr;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "xcbeautify";
> +  version = "1.4.0";
> +  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
> +
> +

```suggestion
```

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.16-unstable-2024-08-18
Date: Thu, 19 Sep 2024 21:05:34 +0000
Message-ID: <336255.rc1767596167@nixpkgs.nixlore.dev>
In-Reply-To: <336255.patch.3115573f29ee@nixpkgs.nixlore.dev>
References: <336255@nixpkgs.nixlore.dev> <336255.patch.3115573f29ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336255#discussion_r1767596167
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zutty/package.nix b/pkgs/by-name/zu/zutty/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  libXmu,
> +  glew,
> +  ucs-fonts,
> +  nixosTests,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "zutty";
> +  version = "0.16-1-g04b2ca3";

```suggestion
  version = "0.16-unstable-2024-08-18";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

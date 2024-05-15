From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miracode: init at 1.0
Date: Wed, 15 May 2024 16:37:51 +0000
Message-ID: <311743.rc1601950906@nixpkgs.nixlore.dev>
In-Reply-To: <311743.patch.7db4467e36a1@nixpkgs.nixlore.dev>
References: <311743@nixpkgs.nixlore.dev> <311743.patch.7db4467e36a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311743#discussion_r1601950906
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miracode/package.nix b/pkgs/by-name/mi/miracode/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/IdreesInc/Miracode/releases/download/v${version}/Miracode.ttf";
> +    hash = "sha256-Q+/D/TPlqOt779qYS/dF7ahEd3Mm4a4G+wdHB+Gutmo=";
> +  };
> +
> +  sourceRoot = ".";
> +  unpackCmd = ''cp "$curSrc" $(basename $curSrc)'';
> +

```suggestion
  dontUnpack = true;
```

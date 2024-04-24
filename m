From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iscc: init at 6.2.2
Date: Wed, 24 Apr 2024 17:57:24 +0000
Message-ID: <300740.rc1578305626@nixpkgs.nixlore.dev>
In-Reply-To: <300740.patch.69051936b2c1@nixpkgs.nixlore.dev>
References: <300740@nixpkgs.nixlore.dev> <300740.patch.69051936b2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300740#discussion_r1578305626
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +
> +let
> +  version = "6.2.2";
> +  majorVersion = builtins.substring 0 1 version;
> +in
> +stdenv.mkDerivation rec {
> +  name = "iscc";

```suggestion
  pname = "iscc";
```

`name` will be populated by stdenv from the `pname` and `version` and whatever prefixes are needed

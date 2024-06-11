From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpd: init at R117-15572.B
Date: Tue, 11 Jun 2024 21:06:24 +0000
Message-ID: <263902.rc1635481570@nixpkgs.nixlore.dev>
In-Reply-To: <263902.patch.ccc9c2732870@nixpkgs.nixlore.dev>
References: <263902@nixpkgs.nixlore.dev> <263902.patch.ccc9c2732870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263902#discussion_r1635481570
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpd/package.nix b/pkgs/by-name/vp/vpd/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "0827891b4ea45375ca3d9fd395d3161bbd65144e";
> +    hash = "sha256-7840GSQU7g0Mtq96avpJ2QM60xF9QyYmSLgRhDTfjk8=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ libuuid ];
> +
> +  buildFlags = [ "VERSION=release-${finalAttrs.version}" ];

```suggestion
  buildFlags = [ "VERSION=release-R${finalAttrs.version}" ];
```

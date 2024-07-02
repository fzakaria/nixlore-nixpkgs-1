From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ducker: init at 0.0.3
Date: Tue, 02 Jul 2024 18:39:08 +0000
Message-ID: <323004.rc1662999102@nixpkgs.nixlore.dev>
In-Reply-To: <323004.patch.d661c5146a1d@nixpkgs.nixlore.dev>
References: <323004@nixpkgs.nixlore.dev> <323004.patch.d661c5146a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323004#discussion_r1662999102
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/ducker/package.nix b/pkgs/by-name/du/ducker/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "ducker";
> +    rev = "v${version}";
> +    hash = "sha256-rCzn+uv60LUB8H8reth6Mus3VBgBNPqLRgCWz+nXDDw=";
> +  };
> +
> +  cargoHash = "sha256-qRnduB1ZH6sSumRhtlKIm8heflvbutS5Xy2ODhFrQRQ=";
> +
> +  # There is no tests

nit:

```suggestion
  # There are no tests
```

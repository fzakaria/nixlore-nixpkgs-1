From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Fri, 16 Feb 2024 02:10:43 +0000
Message-ID: <289152.rc1491881034@nixpkgs.nixlore.dev>
In-Reply-To: <289152.patch.e759a00acfc0@nixpkgs.nixlore.dev>
References: <289152@nixpkgs.nixlore.dev> <289152.patch.e759a00acfc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289152#discussion_r1491881034
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/figurine/default.nix b/pkgs/tools/misc/figurine/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "arsham";
> +    repo = "figurine";
> +    rev = "v${version}";
> +    hash = "sha256-1q6Y7oEntd823nWosMcKXi6c3iWsBTxPnSH4tR6+XYs=";
> +  };
> +
> +  vendorSha256 = "sha256-mLdAaYkQH2RHcZft27rDW1AoFCWKiUZhh2F0DpqZELw=";

```suggestion
  vendorHash = "sha256-mLdAaYkQH2RHcZft27rDW1AoFCWKiUZhh2F0DpqZELw=";
```

`vendorSha256` is deprecated. Please use `vendorHash` instead (same value).

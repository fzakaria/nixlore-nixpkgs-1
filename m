From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Wed, 18 Dec 2024 10:52:18 +0000
Message-ID: <355232.rc1890032261@nixpkgs.nixlore.dev>
In-Reply-To: <355232.patch.cacb84d79c90@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.patch.cacb84d79c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1890032261
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binexport/package.nix b/pkgs/by-name/bi/binexport/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  boost183,
> +  abseil-cpp,
> +  gtest,
> +  protobuf,
> +  ida-sdk_8,
> +
> +  enableBinaryNinja ? true,
> +  enableIDA ? true,

```suggestion
  enableIDA ? false,
```

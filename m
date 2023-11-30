From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doge: move to pkgs/by-name & 3.5.0 -> 3.6.0 & add patch adding a small doge
Date: Thu, 30 Nov 2023 20:04:17 +0000
Message-ID: <267244.rc1411203646@nixpkgs.nixlore.dev>
In-Reply-To: <267244.patch.a336d0190cb0@nixpkgs.nixlore.dev>
References: <267244@nixpkgs.nixlore.dev> <267244.patch.a336d0190cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267244#discussion_r1411203646
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doge/package.nix b/pkgs/by-name/do/doge/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "Olivia5k";
> +    repo = "doge";
> +    rev = version;
> +    hash = "sha256-72nRghD5k0ofrlvV3hEdyrr6uzV4+8At1bOCmRZTxhk=";
> +  };
> +
> +  patches = [
> +    # fetch patch from pull 66 which adds as small doge

```suggestion
    # https://github.com/Olivia5k/doge/pull/66, adds a small doge
```

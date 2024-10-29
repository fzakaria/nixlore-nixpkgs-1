From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Tue, 29 Oct 2024 21:43:48 +0000
Message-ID: <312995.rc1821569077@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.196f141973be@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.196f141973be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1821569077
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ropebwt2/package.nix b/pkgs/by-name/ro/ropebwt2/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "lh3";
> +    repo = "ropebwt2";
> +    rev = "bd8dbd3db2e9e3cff74acc2907c0742c9ebbf033";
> +    hash = "sha256-R/VvbprwcfXF2TBZOYmc1MU3AzCcXFfWCHoYYumXtI8=";
> +  };
> +
> +  buildInputs = [ zlib ];
> +  installPhase = ''

```suggestion
  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
  installPhase = ''
```

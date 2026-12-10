From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 10 Dec 2026 18:12:12 +0000
Message-ID: <596440.rc4876962145@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4876962145
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210181212.GXeuPasiQxUx6PbiXwLE7Voq1YUs2kuQpqa3Ujbb-IY@z>

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  zlib,
> +}:
> +
> +let
> +  xxhash = fetchFromGitHub {
> +    owner = "Cyan4973";
> +    repo = "xxHash";
> +    rev = "v0.8.3";

```suggestion
    tag = "v0.8.3";
```

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsx: init at 4.19.3
Date: Thu, 20 Mar 2025 16:33:40 +0000
Message-ID: <391467.rc2006038761@nixpkgs.nixlore.dev>
In-Reply-To: <391467.patch.2f0949c45d38@nixpkgs.nixlore.dev>
References: <391467@nixpkgs.nixlore.dev> <391467.patch.2f0949c45d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391467#discussion_r2006038761
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tsx";
> +  version = "4.19.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "privatenumber";
> +    repo = "tsx";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

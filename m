From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormchecker: init at 1.10.0
Date: Wed, 25 Jun 2025 06:37:16 +0000
Message-ID: <419571.rc2165913291@nixpkgs.nixlore.dev>
In-Reply-To: <419571.patch.ba437568ff89@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev> <419571.patch.ba437568ff89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571#discussion_r2165913291
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stormchecker/package.nix b/pkgs/by-name/st/stormchecker/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  l3ppSrc = fetchFromGitHub {
> +    owner = "hbruintjes";
> +    repo = "l3pp";
> +    rev = "e4f8d7fe6c328849aff34d2dfd6fd592c14070d5";
> +    sha256 = "sha256-F6Y9V9zPGtFkSUR7WdrBBldoSmgna0NK8sXHIyGpoC0=";
> +  };
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Same as above

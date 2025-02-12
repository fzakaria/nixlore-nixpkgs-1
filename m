From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigimports: init at 0.1.0
Date: Wed, 12 Feb 2025 09:58:08 +0000
Message-ID: <381365.rc1952331215@nixpkgs.nixlore.dev>
In-Reply-To: <381365.patch.483518ffc9e6@nixpkgs.nixlore.dev>
References: <381365@nixpkgs.nixlore.dev> <381365.patch.483518ffc9e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381365#discussion_r1952331215
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zigimports/package.nix b/pkgs/by-name/zi/zigimports/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "zigimports";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tusharsadhwani";
> +    repo = "zigimports";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

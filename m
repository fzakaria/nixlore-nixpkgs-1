From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configarr: init at 1.13.4
Date: Mon, 28 Apr 2025 17:09:15 +0000
Message-ID: <402381.rc2064118635@nixpkgs.nixlore.dev>
In-Reply-To: <402381.rc2063082624@nixpkgs.nixlore.dev>
References: <402381@nixpkgs.nixlore.dev> <402381.rc2063082624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402381#discussion_r2064118635
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/configarr/package.nix b/pkgs/by-name/co/configarr/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "configarr";
> +  version = "1.13.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "raydak-labs";
> +    repo = "configarr";
> +    rev = "v1.13.4";

Re: finalAttrs, https://github.com/NixOS/nixpkgs/issues/310373.
If I am to use tag, which seems correct, I would prefer
```nix
tag = "v1.13.4";
```

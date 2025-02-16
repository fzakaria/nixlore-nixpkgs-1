From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: 2.1.2 -> 2.1.6
Date: Sun, 16 Feb 2025 20:17:19 +0000
Message-ID: <380904.rc1957405430@nixpkgs.nixlore.dev>
In-Reply-To: <380904.patch.b9301b2be9ca@nixpkgs.nixlore.dev>
References: <380904@nixpkgs.nixlore.dev> <380904.patch.b9301b2be9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380904#discussion_r1957405430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
> @@ -58,7 +58,7 @@ stdenvNoCC.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/Bisq-${version}.deb";
> -    sha256 = "0zgv70xlz3c9mrwmiaa1dgagbc441ppk2vrkgard8zjrvk8rg7va";
> +    sha256 = "0zgh79njb0i28w1dy3jmvgyvb4v162dkkx8vscxkc4rhvxk1fvg3";

```suggestion
    hash = "sha256-420XZt8wEzY70xv1OZswYZO1/dtVDt8CRyKCJW068H0=";
```

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Mon, 19 May 2025 02:47:13 +0000
Message-ID: <408461.rc2094751474@nixpkgs.nixlore.dev>
In-Reply-To: <408461.r2849258599@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev> <408461.r2849258599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#discussion_r2094751474
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "y-cruncher";
> +  version = "0.8.6.9545";
> +
> +  src = fetchurl {
> +    url = "https://cdn.numberworld.org/y-cruncher-downloads/y-cruncher%20v${version}-static.tar.xz";
> +    sha256 = "sha256-R57uTP45CXGi3+dcH0eyxR2ewjZKNxIyGHyh6mh7FUk=";

```suggestion
    hash = "sha256-R57uTP45CXGi3+dcH0eyxR2ewjZKNxIyGHyh6mh7FUk=";
```

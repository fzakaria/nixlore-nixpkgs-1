From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Mon, 04 Mar 2024 22:56:43 +0000
Message-ID: <292527.rc1511902843@nixpkgs.nixlore.dev>
In-Reply-To: <292527.patch.6893d06d3e80@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.patch.6893d06d3e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1511902843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  version = "1.0.15";
> +in
> +stdenv.mkDerivation {
> +  pname = "tana";
> +  inherit version buildInputs;
> +
> +  src = fetchurl {
> +    url = "https://github.com/tanainc/tana-desktop-releases/releases/download/v1.0.15/tana_${version}_amd64.deb";

```suggestion
    url = "https://github.com/tanainc/tana-desktop-releases/releases/download/v${version}/tana_${version}_amd64.deb";
```

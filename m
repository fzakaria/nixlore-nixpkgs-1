From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] new python package spectra: init at 0.0.11
Date: Fri, 22 Nov 2024 10:09:25 +0000
Message-ID: <347979.rc1853670156@nixpkgs.nixlore.dev>
In-Reply-To: <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
References: <347979@nixpkgs.nixlore.dev> <347979.patch.2af25d1f4083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347979#discussion_r1853670156
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bustools/package.nix b/pkgs/by-name/bu/bustools/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "bustools";
> +  version = "0.44.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "BUStools";
> +    repo = "bustools";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

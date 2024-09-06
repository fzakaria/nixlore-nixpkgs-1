From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmutils: init at 20230902
Date: Fri, 06 Sep 2024 21:27:38 +0000
Message-ID: <340184.rc1747736615@nixpkgs.nixlore.dev>
In-Reply-To: <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
References: <340184@nixpkgs.nixlore.dev> <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340184#discussion_r1747736615
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmutils/package.nix b/pkgs/by-name/sc/scmutils/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "scmutils";
> +  version = "20230902";
> +
> +  src = fetchurl {
> +    url = "https://groups.csail.mit.edu/mac/users/gjs/6946/mechanics-system-installation/native-code/${pname}-src-${version}.tar.gz";
> +    sha256 = "sha256-9/shOxoKwJ4uDTHmvXqhemgy3W+GUCmoqFm5e1t3W0M=";

```suggestion
    hash = "sha256-9/shOxoKwJ4uDTHmvXqhemgy3W+GUCmoqFm5e1t3W0M=";
```

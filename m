From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: 3.0.0 -> 3.0.2
Date: Wed, 25 Oct 2023 22:19:52 +0000
Message-ID: <262691.rc1372379123@nixpkgs.nixlore.dev>
In-Reply-To: <262691.patch.a1089bdd1219@nixpkgs.nixlore.dev>
References: <262691@nixpkgs.nixlore.dev> <262691.patch.a1089bdd1219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262691#discussion_r1372379123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -120,6 +122,20 @@ stdenv.mkDerivation rec {
> [...]
> +      new_version="$(curl -s https://www.argyllcms.com/ |
> +          pcregrep -o1 '>Current Version ([0-9.]+) ')"
> +      update-source-version ${pname} "$new_version"
> +    '';
> +  };
> +
>    meta = with lib; {
>      homepage = "http://www.argyllcms.com";

```suggestion
    homepage = "https://www.argyllcms.com/";
```

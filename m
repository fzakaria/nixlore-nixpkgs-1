From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:44:33 +0000
Message-ID: <299049.rc1567739422@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.35fedceb8b3d@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.35fedceb8b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567739422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libigl/package.nix b/pkgs/by-name/li/libigl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # to avoid configure-time downloads of many things.
> +  installPhase = ''
> +    mkdir -p $out/include
> +    cp -r include/igl $out/include
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple MPL-2.0-licensed C++ geometry processing library.";

```suggestion
    description = "Simple C++ geometry processing library";
```

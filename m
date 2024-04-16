From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:46:22 +0000
Message-ID: <299049.rc1567741447@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.835c1cbf1084@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.835c1cbf1084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567741447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corto/package.nix b/pkgs/by-name/co/corto/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  # ref. https://github.com/cnr-isti-vclab/corto/pull/44
> +  postPatch = ''
> +    sed -e '1i #include <cstdint>' -i include/corto/tunstall.h
> +    sed -e '1i #include <cstdint>' -i src/meshloader.h
> +  '';
> +
> +  meta = with lib; {
> +    description = "Mesh compression library, designed for rendering and speed.";

```suggestion
    description = "Mesh compression library, designed for rendering and speed";
```

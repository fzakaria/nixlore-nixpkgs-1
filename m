From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 17:43:04 +0000
Message-ID: <299049.rc1567737862@nixpkgs.nixlore.dev>
In-Reply-To: <299049.patch.df69ac58f030@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev> <299049.patch.df69ac58f030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#discussion_r1567737862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openctm/package.nix b/pkgs/by-name/op/openctm/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  makefile = if stdenv.isDarwin then "Makefile.macosx" else "Makefile.linux";
> +
> +  preInstall = "mkdir -p $bin/bin $dev/include $out/lib $man/share/man/man1";
> +
> +  meta = with lib; {
> +    description = "a file format, a software library and a tool set for compression of 3D triangle meshes";
> +    homepage = "http://openctm.sourceforge.net/";

```suggestion
    homepage = "https://sourceforge.net/projects/openctm/";
```

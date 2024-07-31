From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump fprintd-tod and libfprintd-tod
Date: Wed, 31 Jul 2024 11:29:42 +0000
Message-ID: <328139.rc1698353067@nixpkgs.nixlore.dev>
In-Reply-To: <328139.patch.e8c592767784@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev> <328139.patch.e8c592767784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139#discussion_r1698353067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
> @@ -1,21 +1,22 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.freedesktop.org";
>      owner = "3v1n0";
>      repo = "libfprint-tod-vfs0090";
> -    rev = "6084a1545589beec0c741200b18b0902cca225ba";
> -    sha256 = "sha256-tSML/8USd/LuHF/YGLvNgykixF6VYtfE4SXzeV47840=";
> +    rev = "${version}";

```suggestion
    rev = version;
```

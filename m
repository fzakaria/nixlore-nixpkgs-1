From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libratbag: fix ratbagctl execution
Date: Fri, 17 May 2024 14:22:46 +0000
Message-ID: <312411.rc1605097513@nixpkgs.nixlore.dev>
In-Reply-To: <312411.patch.69ff3b14cc83@nixpkgs.nixlore.dev>
References: <312411@nixpkgs.nixlore.dev> <312411.patch.69ff3b14cc83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312411#discussion_r1605097513
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libratbag/default.nix b/pkgs/os-specific/linux/libratbag/default.nix
> @@ -12,14 +12,14 @@ stdenv.mkDerivation rec {
>      rev    = "v${version}";
>      sha256 = "sha256-TQ8DVj4yqq3IA0oGnLDz+QNTyNRmGqspEjkPeBmXNew=";
>    };
> -
>    nativeBuildInputs = [
> -    meson ninja pkg-config gitMinimal swig check valgrind
> +    meson ninja pkg-config gitMinimal swig check valgrind wrapGAppsHook

```suggestion
    meson ninja pkg-config gitMinimal swig check valgrind wrapGAppsHook3
```

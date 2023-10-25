From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breakpad: unstable-3b3469e -> 2023.01.27
Date: Wed, 25 Oct 2023 22:32:36 +0000
Message-ID: <263284.rc1372386779@nixpkgs.nixlore.dev>
In-Reply-To: <263284.patch.ffa18023e090@nixpkgs.nixlore.dev>
References: <263284@nixpkgs.nixlore.dev> <263284.patch.ffa18023e090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263284#discussion_r1372386779
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/breakpad/default.nix b/pkgs/development/misc/breakpad/default.nix
> @@ -1,35 +1,32 @@
> [...]
> +  version = "2023.01.27";
>  
>    src = fetchgit {
>      url = "https://chromium.googlesource.com/breakpad/breakpad";
> -    rev = "3b3469e9ed0de3d02e4450b9b95014a4266cf2ff";
> -    sha256 = "bRGOBrGPK+Zxp+KK+E5MFkYlDUNVhVeInVSwq+eCAF0=";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-8msKz0K10r13TwM3oS6GCIlMdf8k8HBKfKJkPmrUrIs=";

```suggestion
    hash = "sha256-8msKz0K10r13TwM3oS6GCIlMdf8k8HBKfKJkPmrUrIs=";
```

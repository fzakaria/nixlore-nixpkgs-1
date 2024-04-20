From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 20 Apr 2024 19:40:38 +0000
Message-ID: <303682.rc1573382231@nixpkgs.nixlore.dev>
In-Reply-To: <303682.patch.6156a117b118@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.patch.6156a117b118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1573382231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/implot/demos/default.nix b/pkgs/by-name/im/implot/demos/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  patches = [
> +    # cmake
> +    (fetchpatch {
> +      url = "https://github.com/epezent/implot_demos/commit/85a59612c102f8da97d6ead04f528f4c88f4ef9a.patch";
> +      hash = "sha256-HRhfC3TUwz9Mv+1ODabaDxTWUaj4Nx1iH7C6vjUPo2s=";
> +    })
> +
> +    # undefined symbols

```suggestion
    # CMakeLists.txt: try find_package first 
```

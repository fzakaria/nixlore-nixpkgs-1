From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 20 Apr 2024 19:40:27 +0000
Message-ID: <303682.rc1573382172@nixpkgs.nixlore.dev>
In-Reply-To: <303682.patch.6156a117b118@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.patch.6156a117b118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1573382172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/implot/demos/default.nix b/pkgs/by-name/im/implot/demos/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "implot_demos";
> +    rev = "f33219d3ade192a2333d4a32e749842010952a29";
> +    hash = "sha256-Xq0kVk8qncj/BzQyIX/l1OLvPSQJU8ckTxIIfLZdO/g=";
> +  };
> +
> +
> +  patches = [
> +    # cmake

```suggestion
    # demos&app: fix build, missing symbols, etc 
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 14:08:45 +0000
Message-ID: <367695.rc1981479304@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.4d2c7ad003e9@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.4d2c7ad003e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981479304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-tests/default.nix b/pkgs/development/rocm-modules/6/rocm-tests/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  name = "rocm-tests";
> +  nativeBuildInputs = [
> +    clr
> +  ];
> +  src = emptyDirectory;
> +  postInstall = ''
> +    mkdir $out
> +    touch $out/empty

```suggestion
    touch $out
```

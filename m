From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wivrn: init at 0.15
Date: Mon, 08 Apr 2024 15:06:06 +0000
Message-ID: <299830.rc1556006197@nixpkgs.nixlore.dev>
In-Reply-To: <299830@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830#discussion_r1556006197
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    cmake
> +    cudaPackages.cuda_nvcc
> +    git
> +    pkg-config
> +    python3
> +  ];
> +
> +  buildInputs = [

needs `libGL` to support GL ES clients

StereoKit error:
```
[SK info] Couldn't load required extension [XR_KHR_opengl_es_enable]
```

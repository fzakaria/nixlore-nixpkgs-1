From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saunafs: init at 4.0.1
Date: Tue, 26 Mar 2024 09:32:10 +0000
Message-ID: <297811.rc1538877524@nixpkgs.nixlore.dev>
In-Reply-To: <297811.patch.3d9749f88bcc@nixpkgs.nixlore.dev>
References: <297811@nixpkgs.nixlore.dev> <297811.patch.3d9749f88bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297811#discussion_r1538877524
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  spdlog,
> +  yaml-cpp,
> +  fuse3,
> +  pkg-config,
> +  zlib,
> +  zstd,
> +  bzip2,
> +  lzma,

```suggestion
  xz,
```

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 21:18:14 +0000
Message-ID: <385636.rc1976720238@nixpkgs.nixlore.dev>
In-Reply-To: <385636.patch.7c12d2cf8931@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev> <385636.patch.7c12d2cf8931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#discussion_r1976720238
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      boost
> +      ffmpeg.dev
> +      ncnn
> +      shaderc
> +      spdlog
> +      vulkan-headers
> +      vulkan-loader
> +      vulkan-tools

```suggestion
      spdlog
      vulkan-headers
      vulkan-loader
```
`shaderc` and `vulkan-tools` do not appeared to be required?

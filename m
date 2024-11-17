From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sun, 17 Nov 2024 03:26:59 +0000
Message-ID: <356497.rc1845281387@nixpkgs.nixlore.dev>
In-Reply-To: <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845281387
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  stdenv,
> +  vulkan-headers,
> +  vulkan-loader,
> +}:
> +# upscayl-ncnn is a fork of /pkgs/by-name/re/realesrgan-ncnn-vulkan, so the nix package is basically the same.
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "20240601-103425";
> +  pname = "upscayl-ncnn";

```suggestion
  pname = "upscayl-ncnn";
  version = "20240601-103425";
```
Nit

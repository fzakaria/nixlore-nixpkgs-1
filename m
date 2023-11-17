From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux.kernel: parse and fetch next-MMMMYYYDD kernels
Date: Fri, 17 Nov 2023 07:25:56 +0000
Message-ID: <266027.rc1396797202@nixpkgs.nixlore.dev>
In-Reply-To: <266027.patch.794832935291@nixpkgs.nixlore.dev>
References: <266027@nixpkgs.nixlore.dev> <266027.patch.794832935291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266027#discussion_r1396797202
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/mainline.nix b/pkgs/os-specific/linux/kernel/mainline.nix
> @@ -6,8 +6,14 @@ let
>    inherit (thisKernel) version;
>  
>    src =
> +    # -next kernels are a special case because they don't have tarballs on the CDN

```suggestion
    # -next and testing kernels are a special case because they don't have tarballs on the CDN
```

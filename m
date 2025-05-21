From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-clhpp: 2024.05.08 -> 2024.10.24, modernize
Date: Wed, 21 May 2025 16:40:37 +0000
Message-ID: <396981.rc2100740532@nixpkgs.nixlore.dev>
In-Reply-To: <396981.patch.f3f281a2e0b1@nixpkgs.nixlore.dev>
References: <396981@nixpkgs.nixlore.dev> <396981.patch.f3f281a2e0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396981#discussion_r2100740532
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clhpp/package.nix b/pkgs/by-name/op/opencl-clhpp/package.nix
> @@ -5,17 +5,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "KhronosGroup";
>      repo = "OpenCL-CLHPP";
> -    tag = "v${version}";
> -    sha256 = "sha256-bIm4tGqwWX0IPKH3BwLgkf0T7YFrkN6vemYvdPrqUpw=";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-b5f2qFJqLdGEMGnaUY8JmWj2vjZscwLua4FhgC4YP+k=";

```suggestion
    hash = "sha256-b5f2qFJqLdGEMGnaUY8JmWj2vjZscwLua4FhgC4YP+k=";
```

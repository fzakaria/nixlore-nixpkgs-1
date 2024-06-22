From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: unstable-2023-10-20 -> unstable-2024-06-21
Date: Sat, 22 Jun 2024 11:16:08 +0000
Message-ID: <321728.rc1649631692@nixpkgs.nixlore.dev>
In-Reply-To: <321728.patch.572484085a6f@nixpkgs.nixlore.dev>
References: <321728@nixpkgs.nixlore.dev> <321728.patch.572484085a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321728#discussion_r1649631692
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -16,8 +16,8 @@ stdenvNoCC.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "fonts";
> -    rev = "990be3ed8f77e31c26bf07b148d6a74b8e6241cf";
> -    sha256 = "sha256-ffLXzaniHkWxGQpvlJpiO6/SAdbI3FONgTaq8Xu+WY0=";
> +    rev = "d5ea3092960d3d5db0b7a9890c828bafbf159c51";
> +    sha256 = "sha256-jQVwAgrZzdCVD4aaX4vYJLqj67t9vn60bYPuBWWMbBg=";

```suggestion
    hash = "sha256-jQVwAgrZzdCVD4aaX4vYJLqj67t9vn60bYPuBWWMbBg=";
```

From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-hdr-layer-kwin6: 0-unstable-2024-10-19 -> 0-unstable-2024-12-27
Date: Mon, 06 Jan 2025 03:04:50 +0000
Message-ID: <371178.rc1903604791@nixpkgs.nixlore.dev>
In-Reply-To: <371178.patch.4a70752e53d6@nixpkgs.nixlore.dev>
References: <371178@nixpkgs.nixlore.dev> <371178.patch.4a70752e53d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371178#discussion_r1903604791
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
> @@ -39,8 +39,8 @@ stdenv.mkDerivation rec {
> [...]
>      owner = "Zamundaaa";
>      repo = "VK_hdr_layer";
> -    rev = "e173f2617262664901039e3c821929afce05d2c1";
> -    hash = "sha256-hBxRwbn29zFeHcRpfMF6I4piSASpN2AvZY0ci5Utj4U=";
> +    rev = "1534ef826bfecf525a6c3154f2e3b52d640a79cf";
> +    hash = "sha256-LaI7axY+O6MQ/7xdGlTO3ljydFAvqqdZpUI7A+B2Ilo=";
>      fetchSubmodules = true;
>    };

`passthru.updateScripts = unstableGitUpdater {};`

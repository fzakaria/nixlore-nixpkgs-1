From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpt4all: 2.8.0 -> 3.2.1
Date: Thu, 29 Aug 2024 14:50:09 +0000
Message-ID: <337747.rc1736392194@nixpkgs.nixlore.dev>
In-Reply-To: <337747.patch.abcf14644a7a@nixpkgs.nixlore.dev>
References: <337747@nixpkgs.nixlore.dev> <337747.patch.abcf14644a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337747#discussion_r1736392194
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
> @@ -56,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=OFF"
>      "-DKOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK=ON"
>      "-DKOMPUTE_OPT_USE_BUILT_IN_FMT=OFF"
> +    "-DLOCAL_EMBEDDING_MODEL_PATH=${finalAttrs.embed_model}"

This line is probably unnecessary with the CMakeLists.txt changes.

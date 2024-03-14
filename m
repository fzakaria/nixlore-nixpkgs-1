From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 14 Mar 2024 15:53:17 +0000
Message-ID: <281576.rc1525120761@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1523620525@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1523620525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1525120761
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -37,7 +37,7 @@ mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>    ] ++ lib.optionals cudaSupport [
> -    cudaPackages.autoAddOpenGLRunpathHook
> +    cudaPackages.autoAddDriverRunpathHook

So, do you want me to remove the `Hook` part?

From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Fri, 15 Mar 2024 15:33:19 +0000
Message-ID: <281576.rc1526466715@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1526436259@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1526436259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1526466715
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -32,31 +47,36 @@ final: _: {
>        {}
>      );
>  
> -  autoAddOpenGLRunpathHook =
> +  autoAddDriverRunpath =

I have no good answer, I just copied what was existing already. So let's do that as well, sure! So those would just become stand-alone packages somewhere?

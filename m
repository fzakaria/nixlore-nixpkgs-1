From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Eval fixes from release-attrpaths-superset.nix optimization (part 2)
Date: Thu, 30 Nov 2023 08:04:51 +0000
Message-ID: <271123.rc1410287502@nixpkgs.nixlore.dev>
In-Reply-To: <271123.patch.bffbf8bb537a@nixpkgs.nixlore.dev>
References: <271123@nixpkgs.nixlore.dev> <271123.patch.bffbf8bb537a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271123#discussion_r1410287502
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
> @@ -25,4 +25,6 @@ rec {
>      cuda-library-samples_cudatoolkit_11_2
>      cuda-library-samples_cudatoolkit_11_3
>      cuda-library-samples_cudatoolkit_11_4;
> +
> +  __attrsFailEvaluation = true;

```suggestion
```

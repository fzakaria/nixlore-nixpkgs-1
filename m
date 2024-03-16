From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Sat, 16 Mar 2024 17:49:20 +0000
Message-ID: <296468.rc1527207876@nixpkgs.nixlore.dev>
In-Reply-To: <296468.patch.f1c23416e376@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev> <296468.patch.f1c23416e376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#discussion_r1527207876
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -9,6 +9,9 @@
>  , testers
>  , cudaSupport ? config.cudaSupport
>  , cudaPackages
> +, rocmSupport ? true

```suggestion
, rocmSupport ? config.rocmSupport
```

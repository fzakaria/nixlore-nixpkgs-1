From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: fix build, 1.32.0 -> 1.32.3
Date: Tue, 07 Jan 2025 16:32:41 +0000
Message-ID: <370258.rc1905750232@nixpkgs.nixlore.dev>
In-Reply-To: <370258.rc1900973884@nixpkgs.nixlore.dev>
References: <370258@nixpkgs.nixlore.dev> <370258.rc1900973884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370258#discussion_r1905750232
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
> @@ -31,30 +32,52 @@ let
> [...]
>    };
>  
>    # these need to be updated for any changes to fetchAttrs
>    depsHash =
>      {
> -      x86_64-linux = "sha256-LkDNPFT7UUCsGPG1dMnwzdIw0lzc5+3JYDoblF5oZVk=";
> +      x86_64-linux = "sha256-KQ0ZxLC/ZLLcypmb1UlVXvLWErLmxuednjKRFaBgKuQ=";
>        aarch64-linux = "sha256-DkibjmY1YND9Q2aQ41bhNdch0SKM5ghY2mjYSQfV30M=";

I wasn't able to generate an aarch64 deps hash natively on an rpi4/8GB either. It also timed out.

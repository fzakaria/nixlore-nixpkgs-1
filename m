From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] walker: 0.7.7 -> 0.8.11
Date: Mon, 11 Nov 2024 14:52:02 +0000
Message-ID: <355093.rc1836800488@nixpkgs.nixlore.dev>
In-Reply-To: <355093.r2427499844@nixpkgs.nixlore.dev>
References: <355093@nixpkgs.nixlore.dev> <355093.r2427499844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355093#discussion_r1836800488
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
> @@ -12,16 +12,16 @@
> [...]
> +  version = "0.8.7";
>  
>    src = fetchFromGitHub {
>      owner = "abenz1267";
>      repo = "walker";
>      rev = "v${version}";
> -    hash = "sha256-UJxLVnKfMLPkzec3XwNHcHE1x5kPFMoyqed0VNgFJ4w=";
> +    hash = "sha256-elnF3WG8sga3QLpUAPjyrYSL1pYqiFfDoLFEjbWDQ/A=";

```suggestion
    hash = "sha256-ivsOyI8RDdUxdlfoiRW+ZElxvQjNezw/Hi2ugvQOMNE=";
```

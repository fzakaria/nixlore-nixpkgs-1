From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxnet: remove cuda support
Date: Fri, 21 Feb 2025 22:18:14 +0000
Message-ID: <382891.rc1966270311@nixpkgs.nixlore.dev>
In-Reply-To: <382891.patch.2563f38d01ea@nixpkgs.nixlore.dev>
References: <382891@nixpkgs.nixlore.dev> <382891.patch.2563f38d01ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382891#discussion_r1966270311
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -107,24 +89,11 @@ stdenv.mkDerivation rec {
> [...]
> -  };
> -
>    meta = with lib; {
>      description = "Lightweight, Portable, Flexible Distributed/Mobile Deep Learning with Dynamic, Mutation-aware Dataflow Dep Scheduler";
>      homepage = "https://mxnet.incubator.apache.org/";
>      maintainers = with maintainers; [ abbradar ];
>      license = licenses.asl20;
>      platforms = platforms.unix;

it doesn't seem to build on darwin

```suggestion
    platforms = platforms.linux;
```

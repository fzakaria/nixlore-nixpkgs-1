From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] liquidsoap: 2.1.4 -> 2.2.2, update dependencies, clean up
Date: Thu, 16 Nov 2023 14:49:17 +0000
Message-ID: <267817.rc1395835739@nixpkgs.nixlore.dev>
In-Reply-To: <267817.patch.64391b832668@nixpkgs.nixlore.dev>
References: <267817@nixpkgs.nixlore.dev> <267817.patch.64391b832668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267817#discussion_r1395835739
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ffmpeg/base.nix b/pkgs/development/ocaml-modules/ffmpeg/base.nix
> @@ -1,15 +1,15 @@
>  { lib, fetchFromGitHub }:
>  
>  rec {
> -  version = "1.1.7";
> +  version = "1.1.8";
>  
>    duneVersion = "3";

```suggestion
```

This line is no longer necessary.

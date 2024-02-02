From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.36.0 -> 1.37.0
Date: Fri, 02 Feb 2024 03:24:24 +0000
Message-ID: <285337.rc1475476448@nixpkgs.nixlore.dev>
In-Reply-To: <285337.patch.2320b8d0eef4@nixpkgs.nixlore.dev>
References: <285337@nixpkgs.nixlore.dev> <285337.patch.2320b8d0eef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285337#discussion_r1475476448
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
> @@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
>      owner = "valos";
>      repo = "Komikku";
>      rev = "v${version}";
> -    hash = "sha256-sX/4Sez6gKSgaUJC7iW2BeVp0y9h64YqQi7FL5fzZ4o=";
> +    hash = "sha256-TQT9AE8KQRPnEFfJOwc1nLWMdMiP+tF/qEGqvsGaX4Y=";

```suggestion
    hash = "sha256-pGOut63+ST1Yqe1Fj0c4cI0du1q4JW7WVA4h+muWGJQ=";
```

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.14.0 -> 1.14.1
Date: Sat, 30 Mar 2024 04:56:37 +0000
Message-ID: <297488.rc1545111065@nixpkgs.nixlore.dev>
In-Reply-To: <297488.patch.a2a28e73b02f@nixpkgs.nixlore.dev>
References: <297488@nixpkgs.nixlore.dev> <297488.patch.a2a28e73b02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297488#discussion_r1545111065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -28,14 +28,14 @@ assert lib.assertOneOf "backend" backend [ "opencl" "cuda" "tensorrt" "eigen" ];
> [...]
> +  githash = "f2dc582f98a79fefeb11b2c37de7db0905318f4f";
>  
>    src = fetchFromGitHub {
>      owner = "lightvector";
>      repo = "katago";
>      rev = "v${version}";
> -    sha256 = "sha256-0WB/weQIJkLXedcOJO7D/N85oXTufvbmyfIp8XdrACg=";
> +    sha256 = "sha256-ZdvHvrtSLwQ5vFMzLdJSJEiGcSent9iskPgpbL1TfhI=";

```suggestion
    hash = "sha256-ZdvHvrtSLwQ5vFMzLdJSJEiGcSent9iskPgpbL1TfhI=";
```

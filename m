From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks-epsilon: 15.5.0 -> 22.2.0
Date: Thu, 11 Apr 2024 06:17:03 +0000
Message-ID: <291454.rc1560483565@nixpkgs.nixlore.dev>
In-Reply-To: <291454.patch.07509a06adfc@nixpkgs.nixlore.dev>
References: <291454@nixpkgs.nixlore.dev> <291454.patch.07509a06adfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291454#discussion_r1560483565
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/numworks-epsilon/default.nix b/pkgs/applications/science/math/numworks-epsilon/default.nix
> @@ -9,17 +9,18 @@
> [...]
> +  version = "22.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "numworks";
>      repo = "epsilon";
>      rev = version;
> -    sha256 = "fPBO3FzZ4k5OxG+Ifc6R/au4Te974HNKAEdHz+aFdSg=";
> +    sha256 = "sha256-E2WaXTn8+Ky9kdZxvQmEt63Ggo6Ns0fZ0Za+rQGIMSg=";

`hash` should be used wherever possible
```suggestion
    hash = "sha256-E2WaXTn8+Ky9kdZxvQmEt63Ggo6Ns0fZ0Za+rQGIMSg=";
```

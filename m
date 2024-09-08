From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.3 -> 1.3.4
Date: Sun, 08 Sep 2024 19:40:30 +0000
Message-ID: <339718.rc1749337897@nixpkgs.nixlore.dev>
In-Reply-To: <339718.rc1749307590@nixpkgs.nixlore.dev>
References: <339718@nixpkgs.nixlore.dev> <339718.rc1749307590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339718#discussion_r1749337897
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -9,14 +9,14 @@ let
> [...]
>            owner = "apptainer";
>            repo = "apptainer";
>            rev = "refs/tags/v${version}";
> -          hash = "sha256-xQZCQa9z1aJ2tVtxMlwcNhlm0EV/nn8OnbfaVZRm4JI=";
> +          hash = "sha256-eByF0OpL1OKGq0wY7kw8Sv9sZuVE0K3TGIm4Chk9PC4=";
>          };
>  
>          # Update by running

@SuperSandro2000 Yes. This can be verified by running `nix-prefetch -E "{ sha256 }: ((import ./. { }).apptainer.overrideAttrs { vendorHash = sha256; }).goModules"` at the Nixpkgs project root.

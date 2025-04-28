From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clpeak: unbrak, 1.1.0 -> 1.1.4; opencl-clhpp: 2024.05.08 -> 2024.10.24
Date: Mon, 28 Apr 2025 15:02:34 +0000
Message-ID: <392046.rc2063865382@nixpkgs.nixlore.dev>
In-Reply-To: <392046.patch.a4c3dd1f1219@nixpkgs.nixlore.dev>
References: <392046@nixpkgs.nixlore.dev> <392046.patch.a4c3dd1f1219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392046#discussion_r2063865382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clpeak/package.nix b/pkgs/by-name/cl/clpeak/package.nix
> @@ -9,24 +9,16 @@
> [...]
>    };
>  
> -  patches = [
> -    # The cl.hpp header was removed from opencl-clhpp. This patch
> -    # updates clpeak to use the new cp2.hpp header. The patch comes
> -    # from the following PR and was updated to apply against more
> -    # recent versions: https://github.com/krrishnarraj/clpeak/pull/46
> -    ./clpeak-clhpp2.diff

Can we delete the patch file?

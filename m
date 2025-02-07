From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bao: 0.12.1 -> 0.13.0
Date: Fri, 07 Feb 2025 18:33:12 +0000
Message-ID: <380055.rc1946991974@nixpkgs.nixlore.dev>
In-Reply-To: <380055.patch.2d215c6ad3b3@nixpkgs.nixlore.dev>
References: <380055@nixpkgs.nixlore.dev> <380055.patch.2d215c6ad3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380055#discussion_r1946991974
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bao/package.nix b/pkgs/by-name/ba/bao/package.nix
> @@ -6,21 +6,16 @@
> [...]
>      pname = "${pname}_bin";
> -    hash = "sha256-+MjfqIg/aKPWhzxbPJ0dnS4egCj50Ib7ob3zXUSBXRg=";
> +    hash = "sha256-MpMNhL1n8dNJJcJJiDXv/qWUgCNqQIvvcR8veH+abuI=";
>    };
>  
> -  cargoPatches = [
> -    # https://github.com/oconnor663/bao/pull/55
> -    ./test-exe.patch

Please also remove the patch file.

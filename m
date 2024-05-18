From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: fix ldconfig path
Date: Sat, 18 May 2024 11:45:55 +0000
Message-ID: <311951.rc1605772925@nixpkgs.nixlore.dev>
In-Reply-To: <311951.patch.da7ae1baf810@nixpkgs.nixlore.dev>
References: <311951@nixpkgs.nixlore.dev> <311951.patch.da7ae1baf810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311951#discussion_r1605772925
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
> @@ -23,6 +24,12 @@ buildGoModule {
>      hash = "sha256-idgUEbYAfnm/HphVs12Sj1FwG+jmL2BBr0PJnG9BC3A=";
>    };
>  
> +  postPatch = ''
> +    # Replace the placeholder with the actual path to ldconfig

Also it's better to place comment out of scripts.

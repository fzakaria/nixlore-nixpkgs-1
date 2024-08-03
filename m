From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vector: clean and fix
Date: Sat, 03 Aug 2024 01:08:06 +0000
Message-ID: <331865.rc1702424548@nixpkgs.nixlore.dev>
In-Reply-To: <331865.patch.e210e620be7a@nixpkgs.nixlore.dev>
References: <331865@nixpkgs.nixlore.dev> <331865.patch.e210e620be7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331865#discussion_r1702424548
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
> @@ -1,58 +1,77 @@
> [...]
>      packaging
>    ];
>  
> -  checkInputs = [
> +  nativeCheckInputs = [
>      awkward
> +    dask-awkward
>      notebook

Doesn't seem to depend on notebook.

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: 0.0.9-alpha -> 0.0.10-alpha
Date: Tue, 21 Jan 2025 20:10:35 +0000
Message-ID: <375597.rc1924307053@nixpkgs.nixlore.dev>
In-Reply-To: <375597.patch.06eb65540a78@nixpkgs.nixlore.dev>
References: <375597@nixpkgs.nixlore.dev> <375597.patch.06eb65540a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375597#discussion_r1924307053
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
> @@ -7,14 +7,15 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "exo-explore";
>      repo = "exo";
> -    tag = "v${version}";
> -    hash = "sha256-H3Jxq0GS3Ha9cDsIHCsTupD0/Mp80Mxf2NvAyZytTb0=";
> +    # TODO: git tag for 0.0.10-alpha starts with 'vv' instead of 'v'

There is another tag without the extra v: https://github.com/exo-explore/exo/compare/vv0.0.10-alpha...v0.0.10-alpha

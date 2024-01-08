From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lshw: unstable-2023-03-20 -> 02.20
Date: Mon, 08 Jan 2024 19:17:20 +0000
Message-ID: <279592.rc1445220887@nixpkgs.nixlore.dev>
In-Reply-To: <279592.rc1445145596@nixpkgs.nixlore.dev>
References: <279592@nixpkgs.nixlore.dev> <279592.rc1445145596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279592#discussion_r1445220887
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lshw/package.nix b/pkgs/by-name/ls/lshw/package.nix
> @@ -11,24 +11,22 @@
> [...]
>    # gets filled as `lshw-B.XX.XX` in `nix-env --query --available --attr nixpkgs.lshw --meta`
>    # See https://github.com/NixOS/nix/pull/4463 for a definitive fix
> -  version = "unstable-2023-03-20";
> +  version = "02.20";
>  
>    src = fetchFromGitHub {
>      owner = "lyonel";
>      repo = pname;

From the [tracking issue](https://github.com/NixOS/nixpkgs/issues/277994) it seems usage of `pname` in `rec` in fine, so I will ignore this issue for now until we have a conclusion for that issue.

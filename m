From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libnvidia-container: 1.16.2 -> 1.17.2; cleanup
Date: Sun, 22 Dec 2024 09:37:10 +0000
Message-ID: <366855.rc1894861672@nixpkgs.nixlore.dev>
In-Reply-To: <366855.rc1894104045@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev> <366855.rc1894104045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855#discussion_r1894861672
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
> @@ -14,44 +14,51 @@
> [...]
> +  version = "1.17.2";
>  
>    src = fetchFromGitHub {
>      owner = "NVIDIA";
>      repo = "libnvidia-container";
>      rev = "v${version}";
> -    sha256 = "sha256-hX+2B+0kHiAC2lyo6kwe7DctPLJWgRdbhlc316OO3r8=";
> +    sha256 = "sha256-JmJKvAOEPyjVx2Frd0tAMBjnAUTMpMh1KBt6wr5RRmk=";

`hash` is updated. Sticked with `rev` instead of `tag`, since the latter doesn't seem to be passed through, so the `src.{tag,rev}` reference in `postPatch` didn't work anymore.

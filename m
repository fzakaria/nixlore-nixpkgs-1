From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libnvidia-container: 1.16.2 -> 1.17.2; cleanup
Date: Fri, 20 Dec 2024 15:54:54 +0000
Message-ID: <366855.rc1894104045@nixpkgs.nixlore.dev>
In-Reply-To: <366855.patch.487998d73a0e@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev> <366855.patch.487998d73a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855#discussion_r1894104045
X-GitHub-Login: philiptaron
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

Use `hash` and `tag` instead of `rev` and `sha256`?

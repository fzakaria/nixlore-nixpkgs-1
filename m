From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 11:57:54 +0000
Message-ID: <279789.rc1570584830@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1570353161@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1570353161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1570584830
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh b/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh
> @@ -0,0 +1,96 @@
> [...]
> +
> +main() {
> +    if [[ $# == 0 ]]; then
> +        usage
> +        exit 1
> +    fi
> +
> +    : "${repo:="$PWD"}"

it's just for detecting whether current directory is already checked out repository, if it's not it downloads stuff to `/tmp/edid`

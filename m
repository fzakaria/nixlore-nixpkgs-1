From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 08 Feb 2024 04:44:14 +0000
Message-ID: <279789.rc1482404342@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1482004953@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1482004953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1482404342
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh b/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh
> @@ -0,0 +1,94 @@
> [...]
> +  fi
> +
> +  repo="${repo:-"$PWD"}"
> +
> +  if [[ -d "$1" ]]; then
> +    repo="$1"
> +    shift
> +  fi

reworked the thing a bit not to use the argument at all and giving example on overriding the directory using `repo=/path/to/EDID`

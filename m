From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2024.906.2 -> 2024.1009.1, refactor
Date: Wed, 09 Oct 2024 12:39:20 +0000
Message-ID: <347450.rc1793450602@nixpkgs.nixlore.dev>
In-Reply-To: <347450.patch.fd53ec0b2a47@nixpkgs.nixlore.dev>
References: <347450@nixpkgs.nixlore.dev> <347450.patch.fd53ec0b2a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347450#discussion_r1793450602
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/update.sh b/pkgs/by-name/os/osu-lazer/update.sh
> @@ -4,13 +4,13 @@ set -eo pipefail
> [...]
> +old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
>  if [[ "$new_version" == "$old_version" ]]; then
>      echo "Up to date"
>      exit 0
>  fi
>  
> -cd ../../..
> +cd ../../../..

same as above

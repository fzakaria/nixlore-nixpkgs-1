From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2024.906.2 -> 2024.1009.1, refactor
Date: Wed, 09 Oct 2024 13:22:09 +0000
Message-ID: <347450.rc1793520044@nixpkgs.nixlore.dev>
In-Reply-To: <347450.rc1793450107@nixpkgs.nixlore.dev>
References: <347450@nixpkgs.nixlore.dev> <347450.rc1793450107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347450#discussion_r1793520044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer-bin/update.sh b/pkgs/by-name/os/osu-lazer-bin/update.sh
> @@ -3,16 +3,16 @@
> [...]
> -old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./bin.nix)"
> +old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
>  if [[ "$new_version" == "$old_version" ]]; then
>      echo "Already up to date."
>      exit 0
>  fi
>  
> -cd ../../..

in the end, it doesn't really matter

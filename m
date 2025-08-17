From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sun, 17 Aug 2025 14:41:04 +0000
Message-ID: <425219.rc2280906752@nixpkgs.nixlore.dev>
In-Reply-To: <425219.rc2280348798@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.rc2280348798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2280906752
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/update.sh b/pkgs/games/anki/update.sh
> @@ -0,0 +1,80 @@
> [...]
> +    fi
> +  fi
> +}
> +
> +trap cleanup EXIT
> +
> +scriptDir="$(cd "${BASH_SOURCE[0]%/*}" && pwd)"
> +cd "$scriptDir"

Indeed, I've been copy-pasting that `cd .. && pwd` snippet in bash scripts for years now.

I've dropped the cd and switched to what you suggested, thanks!

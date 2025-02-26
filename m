From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Wed, 26 Feb 2025 23:48:12 +0000
Message-ID: <385409.rc1972591174@nixpkgs.nixlore.dev>
In-Reply-To: <385409.rc1972581395@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev> <385409.rc1972581395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#discussion_r1972591174
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
> @@ -26,16 +26,27 @@ if [[ "$oldVersion" == "$latestVersion" ]]; then
>      exit 0
>  fi
>  
> -echo "Updating Yazi"
> +echo "Updating sources"

I though about that, but [the repo](https://github.com/yazi-rs/manpages/commits/main/) only has 2 commits, currently, and doesn't appear to be updated. It also lacks any tags, so we can't really tell which manpage version works with which yazi ...

I'd personally prefer if we update it manually for now until things become clearer.

From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Wed, 26 Feb 2025 23:34:23 +0000
Message-ID: <385409.rc1972581395@nixpkgs.nixlore.dev>
In-Reply-To: <385409.patch.fe544f3c0878@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev> <385409.patch.fe544f3c0878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#discussion_r1972581395
X-GitHub-Login: uncenter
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

Maybe?
```suggestion
echo "Updating code source"
```

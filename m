From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Thu, 27 Mar 2025 01:51:19 +0000
Message-ID: <391942.rc2015360713@nixpkgs.nixlore.dev>
In-Reply-To: <391942.rc2008302736@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev> <391942.rc2008302736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#discussion_r2015360713
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -44,7 +44,7 @@ while (( "$n" < "$nParams" )); do
> 
>      case "$p" in
>          -[cSEM] | -MM) dontLink=1 ;;
> -        -cc1) cc1=1 ;;
> +        -cc1 | -fc1) cc1=1 ;;

I put the spaces here to be consistent in style with the other case statements. Plus, if I remove them, `shfmt` adds them back :\

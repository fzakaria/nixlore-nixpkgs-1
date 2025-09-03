From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: hardcode pname values
Date: Wed, 03 Sep 2025 14:41:24 +0000
Message-ID: <413658.rc2319212547@nixpkgs.nixlore.dev>
In-Reply-To: <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
References: <413658@nixpkgs.nixlore.dev> <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413658#discussion_r2319212547
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fishnet/update.bash b/pkgs/by-name/fi/fishnet/update.bash
> @@ -37,7 +37,7 @@ pkg_body="${pkg_body//"$NNUE_SMALL_HASH"/"$new_nnue_small_hash"}"
>  echo "$pkg_body" >"$PKG_FILE"
>  
>  # Update version, src
> -update-source-version "$PNAME" "$new_version" --ignore-same-version --print-changes
> +update-source-version "fishnet" "$new_version" --ignore-same-version --print-changes

You shouldn't update this file after keeping `$PNAME` env.

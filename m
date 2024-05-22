From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 4.8.3 -> 4.10.1
Date: Wed, 22 May 2024 07:08:35 +0000
Message-ID: <313499.rc1609410601@nixpkgs.nixlore.dev>
In-Reply-To: <313499.rc1609323772@nixpkgs.nixlore.dev>
References: <313499@nixpkgs.nixlore.dev> <313499.rc1609323772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313499#discussion_r1609410601
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/update-plexamp.sh b/pkgs/applications/audio/plexamp/update-plexamp.sh
> @@ -42,7 +42,7 @@ if diff "$DEFAULT_NIX" "$WORKING_NIX"; then
>  fi
>  
>  # update sha hash (convenietly provided)
> -sed -i "s@sha.* = .*;@sha512 = \"$SHA512\";@g" "$WORKING_NIX"
> +sed -i "s@hash.* = .*;@hash = \"sha512-$SHA512\";@g" "$WORKING_NIX"

See this SO answer for details: https://stackoverflow.com/questions/6217156/break-a-previous-commit-into-multiple-commits#6217314

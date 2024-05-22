From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 4.8.3 -> 4.10.1
Date: Wed, 22 May 2024 06:32:53 +0000
Message-ID: <313499.rc1609364892@nixpkgs.nixlore.dev>
In-Reply-To: <313499.rc1609323772@nixpkgs.nixlore.dev>
References: <313499@nixpkgs.nixlore.dev> <313499.rc1609323772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313499#discussion_r1609364892
X-GitHub-Login: Redhawk18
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

so commits
1. add myself to the maintainer list
2. fix the update script
3. update the app

How would I uncommit these and split them into that many commits?

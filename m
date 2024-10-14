From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Mon, 14 Oct 2024 19:51:04 +0000
Message-ID: <348402.rc1800000496@nixpkgs.nixlore.dev>
In-Reply-To: <348402.rc1799005060@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev> <348402.rc1799005060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#discussion_r1800000496
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -229,12 +229,14 @@ if [[ -n "$newUrl" ]]; then
>          die "Couldn't evaluate source url from '$attr.$sourceKey'!"
>      fi
>  
> -    # Escape regex metacharacter that are allowed in store path names

> Though maybe we could skip the check with `ignoreSameVersion` when explicit URL is provided.

So `if [[ -z "$ignoreSameVersion" || "$oldUrl" != "$newUrl" ]]; then`?

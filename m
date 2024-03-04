From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certmonger: init at 0.79.19
Date: Mon, 04 Mar 2024 21:59:16 +0000
Message-ID: <290729.rc1511850983@nixpkgs.nixlore.dev>
In-Reply-To: <290729.rc1500718162@nixpkgs.nixlore.dev>
References: <290729@nixpkgs.nixlore.dev> <290729.rc1500718162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290729#discussion_r1511850983
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certmonger/package.nix b/pkgs/by-name/ce/certmonger/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    if [ ! -d "${storeDir}/cas" ]; then
> +      ${coreutils}/bin/mkdir -m 0700 -p "${storeDir}/cas"
> +    fi
> +    if [ ! -d "${storeDir}/local" ]; then
> +      ${coreutils}/bin/mkdir -m 0700 -p "${storeDir}/local"
> +    fi
> +    if [ ! -d "${storeDir}/requests" ]; then
> +      ${coreutils}/bin/mkdir -m 0700 -p "${storeDir}/requests"

fixed, coreutils is already in path. Thanks!

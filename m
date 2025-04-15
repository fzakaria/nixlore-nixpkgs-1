From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Tue, 15 Apr 2025 03:01:32 +0000
Message-ID: <394797.rc2043423829@nixpkgs.nixlore.dev>
In-Reply-To: <394797.rc2041627846@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev> <394797.rc2041627846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#discussion_r2043423829
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/get-maintainer-pings-between.sh b/maintainers/scripts/get-maintainer-pings-between.sh
> @@ -0,0 +1,78 @@
> [...]
> +    mkdir -p "$workdir"
> +
> +    nix-build ci -A eval.attrpathsSuperset -o "$workdir/paths" >&2
> +    mkdir -p "$workdir/intermediates"
> +    nix-build ci -A eval.singleSystem \
> +        --arg evalSystem "$system" \
> +        --arg attrpathFile "$workdir/paths/paths.json" \
> +        --arg chunkSize 10000 \

Done

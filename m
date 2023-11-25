From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Sat, 25 Nov 2023 14:32:34 +0000
Message-ID: <267084.rc1405125231@nixpkgs.nixlore.dev>
In-Reply-To: <267084.rc1403569003@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.rc1403569003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1405125231
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/get-maintainer.sh b/maintainers/scripts/get-maintainer.sh
> @@ -0,0 +1,59 @@
> [...]
> +
> +listAsJSON() {
> +  nix-instantiate --eval --strict --json "${MAINTAINERS_DIR}/maintainer-list.nix"
> +}
> +
> +parseArgs() {
> +  [ $# -gt 0 -a $# -lt 3 ] || \
> +    die "usage: '$0' [selector] value"

Done!

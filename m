From: "MrMonotone" <MrMonotone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Sun, 03 Mar 2024 10:44:07 +0000
Message-ID: <279789.rc1510236028@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1510236028
X-GitHub-Login: MrMonotone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh b/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh
> @@ -0,0 +1,96 @@
> [...]
> +    case "${#lines[@]}" in
> +    0)
> +        log "No matches, try broader patterns?"
> +        exit 1
> +        ;;
> +    1)
> +        log "Matched entries:"
> +        log "- %s" "${lines[@]}"

This should be escaped \-

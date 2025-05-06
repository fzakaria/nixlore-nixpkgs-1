From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryubing: 1.2.86 -> 1.3.1
Date: Tue, 06 May 2025 20:17:51 +0000
Message-ID: <404103.rc2076216561@nixpkgs.nixlore.dev>
In-Reply-To: <404103.rc2076126317@nixpkgs.nixlore.dev>
References: <404103@nixpkgs.nixlore.dev> <404103.rc2076126317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404103#discussion_r2076216561
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryubing/updater.sh b/pkgs/by-name/ry/ryubing/updater.sh
> @@ -4,34 +4,12 @@
> [...]
> -            https://api.github.com/repos/Ryubing/Ryujinx/releases
> -    )
> -    if [ -z "$RELEASE_DATA" ] || [[ $RELEASE_DATA =~ "rate limit exceeded" ]]; then
> -        echo "failed to get release job data" >&2
> -        exit 1
> -    fi
> -    NEW_VERSION=$(echo "$RELEASE_DATA" | jq -r '.[0].name')
> +    echo "Please set NEW_VERSION or COMMIT to the new version or commit hash"

Done, but using gitlab API. Thanks!

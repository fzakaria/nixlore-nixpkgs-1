From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:57:20 +0000
Message-ID: <346043.rc1786096356@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6a54c7f6c92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786096356
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh b/pkgs/os-specific/darwin/apple-source-releases/update-source-releases.sh
> @@ -0,0 +1,85 @@
> [...]
> +    echo "                   Must correspond to a tag in https://github.com/apple-oss-distributions/distribution-macOS" >&2
> +    exit 1
> +fi
> +
> +pkgdir=$(dirname "$(realpath "$0")")
> +
> +lockfile=$pkgdir/versions.json
> +if [  -e "$lockfile" ]; then

Nit: Extra space here before the `-e`.

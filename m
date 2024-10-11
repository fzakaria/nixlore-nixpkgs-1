From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve PR merge check for CI
Date: Fri, 11 Oct 2024 20:43:04 +0000
Message-ID: <347786.rc1797407580@nixpkgs.nixlore.dev>
In-Reply-To: <347786.patch.e6a8855a14cb@nixpkgs.nixlore.dev>
References: <347786@nixpkgs.nixlore.dev> <347786.patch.e6a8855a14cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347786#discussion_r1797407580
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/get-merge-commit.sh b/ci/get-merge-commit.sh
> @@ -0,0 +1,60 @@
> [...]
> +set -euo pipefail
> +
> +log() {
> +    echo "$@" >&2
> +}
> +
> +repo=$1
> +prNumber=$2

Want to do a check to see if that number of arguments are passed to the script?

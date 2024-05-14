From: "ythosa" <ythosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: init at 5.2.1
Date: Tue, 14 May 2024 13:34:58 +0000
Message-ID: <311654.rc1600056920@nixpkgs.nixlore.dev>
In-Reply-To: <311654.rc1600054535@nixpkgs.nixlore.dev>
References: <311654@nixpkgs.nixlore.dev> <311654.rc1600054535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311654#discussion_r1600056920
X-GitHub-Login: ythosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/update.sh b/pkgs/by-name/ch/chatzone-desktop/update.sh
> @@ -0,0 +1,22 @@
> [...]
> +set -eu -o pipefail
> +
> +die() {
> +    echo "updater.sh: error $1" >&2
> +    exit 1
> +}
> +
> +url=$(curl "https://msg.o3.ru/apps/mattermost-desktop-setup-latest-linux" -sLI -o /dev/null -w '%{url_effective}')

I think we should change the host to `chatzone.o3team.ru`

From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: init at 5.2.1
Date: Tue, 14 May 2024 13:42:48 +0000
Message-ID: <311654.rc1600069097@nixpkgs.nixlore.dev>
In-Reply-To: <311654.rc1600054535@nixpkgs.nixlore.dev>
References: <311654@nixpkgs.nixlore.dev> <311654.rc1600054535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311654#discussion_r1600069097
X-GitHub-Login: JarvisCraft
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

> I think we should change the host to chatzone.o3team.ru

That's a neat URL, thanks! I've updates the PR to use it instead.

From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sydbox: 2.2.0 -> 3.28.3
Date: Mon, 18 Nov 2024 09:32:24 +0000
Message-ID: <356793.rc1846171554@nixpkgs.nixlore.dev>
In-Reply-To: <356793.patch.7d2908b81b65@nixpkgs.nixlore.dev>
References: <356793@nixpkgs.nixlore.dev> <356793.patch.7d2908b81b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356793#discussion_r1846171554
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
> @@ -1,77 +1,89 @@
> [...]
> -    url = "https://git.exherbo.org/${pname}.git/snapshot/${pname}-${version}.tar.xz";
> -    sha256 = "0664myrrzbvsw73q5b7cqwgv4hl9a7vkm642s1r96gaxm16jk0z7";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.exherbo.org";
> +    owner = "Sydbox";
> +    repo = "sydbox";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-9IegNFkOWYt+jdpN0rk4S/qyD/NSPaSqmFnMmCl/3Tk=";

_Note:_ There is a mirror at <https://git.sr.ht/~alip/syd>. Just in case `gitlab.exherbo.org` should ever disappear.

From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add phanirithvij, init distrobox-tui, gh-i, gitcs, go-mtree, gup
Date: Wed, 07 Aug 2024 16:11:40 +0000
Message-ID: <332765.rc1707361466@nixpkgs.nixlore.dev>
In-Reply-To: <332765.rc1706867839@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev> <332765.rc1706867839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765#discussion_r1707361466
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distrobox-tui/package.nix b/pkgs/by-name/di/distrobox-tui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "distrobox-tui";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "phanirithvij";
> +    repo = pname;

done

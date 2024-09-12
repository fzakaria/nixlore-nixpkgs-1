From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-ui: init at 0.6.2
Date: Thu, 12 Sep 2024 11:52:27 +0000
Message-ID: <340662.rc1756708357@nixpkgs.nixlore.dev>
In-Reply-To: <340662.patch.061641eacf6f@nixpkgs.nixlore.dev>
References: <340662@nixpkgs.nixlore.dev> <340662.patch.061641eacf6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340662#discussion_r1756708357
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-ui/package.nix b/pkgs/by-name/wi/wireguard-ui/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    owner = "ngoduykhanh";
> +    repo = "wireguard-ui";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-fK7l9I2s0zSxG1g1oQ1KjJZUcypwS9DxnNN7lhVI+1s=";
> +  };
> +
> +  patches = [
> +    ./0001-fix-dependencies-535.patch

The patch is available (and merged) upstream, https://github.com/ngoduykhanh/wireguard-ui/commit/2fdafd34ca6c8f7f1415a3a1d89498bb575a7171, we should fetch it from there [instead of vendoring it](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches).

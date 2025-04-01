From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: init at 0.8.0
Date: Tue, 01 Apr 2025 21:20:54 +0000
Message-ID: <395071.rc2023694083@nixpkgs.nixlore.dev>
In-Reply-To: <395071.rc2023687494@nixpkgs.nixlore.dev>
References: <395071@nixpkgs.nixlore.dev> <395071.rc2023687494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395071#discussion_r2023694083
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bgpkit";
> +    repo = "monocle";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-vpGCYU/vW4cQFuAWxa+ZkuKLB4NSs5tPW2iWVE8iPAk=";
> +  };
> +

I mean, lots of things aren't required. Contributing to nixpkgs is not required, no one is forcing you to. But it is a good idea and increases test coverage which is always good.

From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Wed, 02 Jul 2025 23:06:43 +0000
Message-ID: <420437.rc2181124659@nixpkgs.nixlore.dev>
In-Reply-To: <420437.rc2177752484@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.rc2177752484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2181124659
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cdxj-indexer/default.nix b/pkgs/development/python-modules/cdxj-indexer/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "webrecorder";
> +    repo = "cdxj-indexer";
> +    tag = "v${version}";
> +    hash = "sha256-E3b/IfjngyXhWvRYP9CkQGvBFeC8pAm4KxZA9MwOo4s=";
> +  };
> +
> +  # This upstream performs the questionable practice of pinning transitive
> +  # dependencies to resolve conflicts.

The intention was to address the question of why not all of the deps in requirements.txt are included, but I forgot to put the packages. It doesn't really matter and I'm fine either way.

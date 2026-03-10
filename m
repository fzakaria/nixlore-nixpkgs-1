From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jinja2-git-dir: init at 0.5.0
Date: Tue, 10 Mar 2026 13:11:35 +0000
Message-ID: <406748.rc2911649169@nixpkgs.nixlore.dev>
In-Reply-To: <406748.rc2908218130@nixpkgs.nixlore.dev>
References: <406748@nixpkgs.nixlore.dev> <406748.rc2908218130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406748#discussion_r2911649169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-git-dir/default.nix b/pkgs/development/python-modules/jinja2-git-dir/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-YYdwZ0Hypd2fihpsQ6gPht6vHqcpeYP41TahC9jgxzQ=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [ jinja2 ];
> +
> +  # Tests require a git repo

Hmmm, we normally try to avoid packaging personal projects. This one falls under that. You are the main developer and the project has 0 stars.

So if I follow the guidelines told to me, I would need to reject the PR.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 10 Apr 2024 01:32:25 +0000
Message-ID: <274052.rc1558645507@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1558645507
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17060,6 +17060,13 @@
> [...]
>    };
> +  Rory = {
> +    email = "root@rory.gay";
> +    github = "TheArcaneBrony";
> +    githubId = 13570458;
> +    matrix = "@emma:conduit.rory.gay"; # preferred
> +    name = "Rory";
> +  };

If you want to start "chunking up this PR", this could go in another PR.

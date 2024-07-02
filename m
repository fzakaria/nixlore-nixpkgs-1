From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-tree: init at 0.20.3
Date: Tue, 02 Jul 2024 22:52:39 +0000
Message-ID: <319146.rc1663254729@nixpkgs.nixlore.dev>
In-Reply-To: <319146.rc1660054680@nixpkgs.nixlore.dev>
References: <319146@nixpkgs.nixlore.dev> <319146.rc1660054680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319146#discussion_r1663254729
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dep-tree/package.nix b/pkgs/by-name/de/dep-tree/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    longDescription = ''
> +      dep-tree is a tool for interactively visualizing the complexity of a code base.
> +      It helps analyze the interconnectedness of the codebase and create goals to improve maintainability.
> +    '';
> +    homepage = "https://github.com/gabotechs/dep-tree";
> +    changelog = "https://github.com/gabotechs/dep-tree/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

im a noob and this is giving me a merge conflict to merge it into the first of the 2 commits so.... give me like an hour because re-cloning nixpkgs takes forever XD

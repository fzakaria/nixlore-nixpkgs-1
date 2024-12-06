From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 09:36:48 +0000
Message-ID: <362278.rc1872934158@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.172630455962@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.172630455962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1872934158
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuget-to-json/package.nix b/pkgs/by-name/nu/nuget-to-json/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +        nix
> +        coreutils
> +        jq
> +        xmlstarlet
> +        curl
> +        gnugrep
> +        gawk
> +      ];

I think we can do the same thing in fetch-deps?

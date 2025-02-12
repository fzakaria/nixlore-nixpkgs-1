From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 6.3.3 -> 7.0.1
Date: Wed, 12 Feb 2025 11:25:13 +0000
Message-ID: <377362.rc1952465354@nixpkgs.nixlore.dev>
In-Reply-To: <377362.patch.f33a4d26226c@nixpkgs.nixlore.dev>
References: <377362@nixpkgs.nixlore.dev> <377362.patch.f33a4d26226c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377362#discussion_r1952465354
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -48,13 +48,13 @@ let
> [...]
>      owner = "Chocobozzz";
>      repo = "PeerTube";
>      tag = "v${version}";
> -    hash = "sha256-kPZcCJtnoqE1g0fAuM98IhuDy1E9QBDkFNWrWIpFIDA=";
> +    hash = "sha256-DoUSzqb8lrU+s5R95rxCN/5A8sgb11edAhv0T6YACRo=";
>    };
>  
>    yarnOfflineCacheServer = fetchYarnDeps {

would these yarn hashes not need updating as in https://github.com/NixOS/nixpkgs/pull/365963/files?

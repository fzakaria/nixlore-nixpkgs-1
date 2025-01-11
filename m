From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejabberd: use beamPackages for rebar3WithPlugins
Date: Sat, 11 Jan 2025 14:31:58 +0000
Message-ID: <372942.rc1912059470@nixpkgs.nixlore.dev>
In-Reply-To: <372942.patch.85d43a191c3c@nixpkgs.nixlore.dev>
References: <372942@nixpkgs.nixlore.dev> <372942.patch.85d43a191c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372942#discussion_r1912059470
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -17,10 +17,8 @@
>    gd,
>    autoreconfHook,
>    gawk,
> -  rebar3WithPlugins,
>    fetchFromGitHub,
>    fetchgit,
> -  fetchHex,

fetchHex doesn't use erlang at all, but since it's already in the beamPackages set I moved it for consistency.

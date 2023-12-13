From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime4k: init at 4.0.1
Date: Wed, 13 Dec 2023 10:39:34 +0000
Message-ID: <273830.rc1425168092@nixpkgs.nixlore.dev>
In-Reply-To: <273830.rc1425164971@nixpkgs.nixlore.dev>
References: <273830@nixpkgs.nixlore.dev> <273830.rc1425164971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273830#discussion_r1425168092
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anime4k/package.nix b/pkgs/by-name/an/anime4k/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, runCommandLocal
> +, fetchFromGitHub
> +}:
> +
> +runCommandLocal "anime4k"

why tho? we're just copying files from git to $out. I think we're avoiding preferlocalbuild, disabling phases etc. this way which is better

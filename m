From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 16:30:17 +0000
Message-ID: <383450.rc2014564764@nixpkgs.nixlore.dev>
In-Reply-To: <383450.rc2014156735@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev> <383450.rc2014156735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#discussion_r2014564764
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
> @@ -0,0 +1,69 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitLab,
> +  bubblewrap,
> +  makeWrapper,

I'm happy with either way, but leaning towards `makeBinaryWrapper`. I'll commit the suggested changes and push. TIL, thanks @drupol!

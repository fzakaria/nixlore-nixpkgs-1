From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 16:09:31 +0000
Message-ID: <383450.rc2014526013@nixpkgs.nixlore.dev>
In-Reply-To: <383450.rc2014156735@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev> <383450.rc2014156735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#discussion_r2014526013
X-GitHub-Login: drupol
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

From the [manual](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper), `makeBinaryWrapper` should be the preferred one unless there's a reason not using it.

> Using the makeBinaryWrapper implementation is usually preferred,

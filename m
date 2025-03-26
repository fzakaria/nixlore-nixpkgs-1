From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 16:02:21 +0000
Message-ID: <383450.rc2014512908@nixpkgs.nixlore.dev>
In-Reply-To: <383450.rc2014156735@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev> <383450.rc2014156735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#discussion_r2014512908
X-GitHub-Login: emilazy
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

Why? This is agnostic to the kind of wrapper used, right?

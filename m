From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Tue, 23 Apr 2024 12:57:37 +0000
Message-ID: <306125.rc1576210466@nixpkgs.nixlore.dev>
In-Reply-To: <306125.rc1575893458@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.rc1575893458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1576210466
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  lib,
> +  buildGo122Module,
> +  fetchFromGitHub,
> +  git,
> +  testers,
> +  makeWrapper,
> +}:
> +buildGo122Module rec {

ok, good to know: but 1.22 is the hard requirement for Githooks, with that it was tested.

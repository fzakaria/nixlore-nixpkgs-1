From: "remi-dupre" <remi-dupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: update to 5.10 from 5.9
Date: Thu, 22 Feb 2024 21:57:29 +0000
Message-ID: <290710.rc1499983536@nixpkgs.nixlore.dev>
In-Reply-To: <290710.rc1499979855@nixpkgs.nixlore.dev>
References: <290710@nixpkgs.nixlore.dev> <290710.rc1499979855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290710#discussion_r1499983536
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
> @@ -20,17 +20,17 @@
> [...]
>    pname = "rawtherapee";
> -  version = "5.9";
> +  version = "5.10";
>  
> -  src = fetchFromGitHub {
> -    owner = "Beep6581";
> -    repo = "RawTherapee";
> +  src = fetchgit {

In the [release notes](https://www.rawtherapee.com/downloads/5.10/#news-relevant-to-package-maintainers) from RawTherapee's maintainers they state this :

> To get the source code, either clone from git or use the tarball from https://rawtherapee.com/shared/source/ . Do not use the auto-generated GitHub release tarballs.

I'm not sure how this could differ though, but if it can it could prevent some subtle issue in the future? :shrug:

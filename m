From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: update to 5.10 from 5.9
Date: Thu, 22 Feb 2024 21:53:50 +0000
Message-ID: <290710.rc1499979855@nixpkgs.nixlore.dev>
In-Reply-To: <290710.patch.c890046bd2d3@nixpkgs.nixlore.dev>
References: <290710@nixpkgs.nixlore.dev> <290710.patch.c890046bd2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290710#discussion_r1499979855
X-GitHub-Login: IogaMaster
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

Why switch from fetchFromGitHub

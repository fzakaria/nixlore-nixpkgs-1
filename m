From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: update to 5.10 from 5.9
Date: Fri, 23 Feb 2024 04:17:20 +0000
Message-ID: <290710.rc1500195754@nixpkgs.nixlore.dev>
In-Reply-To: <290710.rc1499979855@nixpkgs.nixlore.dev>
References: <290710@nixpkgs.nixlore.dev> <290710.rc1499979855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290710#discussion_r1500195754
X-GitHub-Login: wegank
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

Would `forceFetchGit = true` do the job?

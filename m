From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stremio: fix license, move to by-name, refactor, add maintainer
Date: Thu, 20 Feb 2025 16:02:05 +0000
Message-ID: <383674.rc1963867688@nixpkgs.nixlore.dev>
In-Reply-To: <383674.patch.d44324b54316@nixpkgs.nixlore.dev>
References: <383674@nixpkgs.nixlore.dev> <383674.patch.d44324b54316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383674#discussion_r1963867688
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio/package.nix b/pkgs/by-name/st/stremio/package.nix
> @@ -3,39 +3,41 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Stremio";
> -    repo = pname;
> -    rev = "v${version}";
> -    fetchSubmodules = true;
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";

tag

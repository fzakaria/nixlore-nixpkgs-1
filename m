From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Tue, 14 May 2024 02:07:08 +0000
Message-ID: <283813.rc1599287128@nixpkgs.nixlore.dev>
In-Reply-To: <283813.rc1598979111@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev> <283813.rc1598979111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#discussion_r1599287128
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -13,29 +12,21 @@
> [...]
> +  version = "2.0.0-unstable-2024-01-25";
>  
>    src = fetchFromGitHub {
>      owner = "ahrm";
>      repo = "sioyek";
> -    rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-GFZaTXJhoBB+rSe7Qk6H6FZJVXr3nO9XgM+LAbS4te4=";
> +    rev = "36cff8dbec4bebdab441c21d4128e01fb89b4237";

because this PR is like 5 months old and if i bump the version then i would need to test it again, and potentially address new issues. This version is still a whole lot better than what is currently in unstable.

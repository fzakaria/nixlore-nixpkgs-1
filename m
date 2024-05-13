From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Mon, 13 May 2024 19:18:40 +0000
Message-ID: <283813.rc1598979111@nixpkgs.nixlore.dev>
In-Reply-To: <283813.patch.9ed5dad1e514@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev> <283813.patch.9ed5dad1e514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#discussion_r1598979111
X-GitHub-Login: stephen-huan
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

Is there a reason this specific commit is used rather than a more recent one?

From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-insta: 1.33.0 -> 1.39-unstable-2024-08-22
Date: Sun, 04 Aug 2024 20:11:12 +0000
Message-ID: <332299.rc1703378874@nixpkgs.nixlore.dev>
In-Reply-To: <332299.patch.1bb9dc1f31ed@nixpkgs.nixlore.dev>
References: <332299@nixpkgs.nixlore.dev> <332299.patch.1bb9dc1f31ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332299#discussion_r1703378874
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-insta/default.nix b/pkgs/development/tools/rust/cargo-insta/default.nix
> @@ -5,18 +5,20 @@
> [...]
> +  version = "1.39-unstable-2024-08-04";
>  
>    src = fetchFromGitHub {
>      owner = "mitsuhiko";
>      repo = "insta";
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-w/dxIQ7KRrn86PwiE/g5L9Gn8KszPF9u/zlwE/FYDu4=";
> +    # rev = "refs/tags/${version}";

Leaving this in comment has no use for either Nix or human. I'd remove it. One can `git blame` to get its history anyway.

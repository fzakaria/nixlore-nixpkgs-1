From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0 -> 12.1.0-unstable-2024-07-02; allow enabling wlroots support
Date: Mon, 22 Jul 2024 10:21:20 +0000
Message-ID: <327228.rc1686324051@nixpkgs.nixlore.dev>
In-Reply-To: <327228.patch.0f4326b2f17d@nixpkgs.nixlore.dev>
References: <327228@nixpkgs.nixlore.dev> <327228.patch.0f4326b2f17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327228#discussion_r1686324051
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +, grim
> +, makeBinaryWrapper
> +, enableWlrSupport ? false
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "flameshot";
> +  version = "12.1.0-unstable-2024-07-02";

maybe comment on why we use the unstable version

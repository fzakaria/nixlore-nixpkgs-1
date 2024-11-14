From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deterministic-zip: init at 5.2.0
Date: Thu, 14 Nov 2024 16:28:21 +0000
Message-ID: <355559.rc1842543529@nixpkgs.nixlore.dev>
In-Reply-To: <355559.patch.0c87aed8aa26@nixpkgs.nixlore.dev>
References: <355559@nixpkgs.nixlore.dev> <355559.patch.0c87aed8aa26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355559#discussion_r1842543529
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deterministic-zip/package.nix b/pkgs/by-name/de/deterministic-zip/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "deterministic-zip";
> +  version = "3.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "timo-reymann";
> +    repo = "deterministic-zip";
> +    rev = "${version}";

Prefix tags with `refs/tags/` to avoid potential collisions with branches

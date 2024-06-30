From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflare-utils: init at 1.2.1
Date: Sun, 30 Jun 2024 21:13:49 +0000
Message-ID: <322322.rc1660309597@nixpkgs.nixlore.dev>
In-Reply-To: <322322.patch.5c44ad4d0d4c@nixpkgs.nixlore.dev>
References: <322322@nixpkgs.nixlore.dev> <322322.patch.5c44ad4d0d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322322#discussion_r1660309597
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-utils/package.nix b/pkgs/by-name/cl/cloudflare-utils/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "cloudflare-utils";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Cyb3r-Jak3";
> +    repo = pname;

There's also a common argument against using `repo = pname` is that it creates a not really needed link between the two attributes.

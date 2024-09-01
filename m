From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoofdpi: init at 0.10.12
Date: Sun, 01 Sep 2024 16:17:59 +0000
Message-ID: <337795.rc1740156399@nixpkgs.nixlore.dev>
In-Reply-To: <337795.patch.39190e44d41b@nixpkgs.nixlore.dev>
References: <337795@nixpkgs.nixlore.dev> <337795.patch.39190e44d41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337795#discussion_r1740156399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  buildGoModule,
> +  ...
> +}:
> +
> +buildGoModule rec {
> +  pname = "SpoofDPI";

pnames should be lower cased

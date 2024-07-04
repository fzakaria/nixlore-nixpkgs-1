From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cached-nix-shell: 0.1.5 -> 0.1.6
Date: Thu, 04 Jul 2024 02:11:10 +0000
Message-ID: <322024.rc1664989677@nixpkgs.nixlore.dev>
In-Reply-To: <322024.rc1659624114@nixpkgs.nixlore.dev>
References: <322024@nixpkgs.nixlore.dev> <322024.rc1659624114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322024#discussion_r1664989677
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cached-nix-shell/package.nix b/pkgs/by-name/ca/cached-nix-shell/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "cached-nix-shell";
> +  version = "0.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "xzfc";
> +    repo = pname;

Fixed.

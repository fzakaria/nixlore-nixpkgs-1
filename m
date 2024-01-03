From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 23:20:56 +0000
Message-ID: <264552.rc1441083118@nixpkgs.nixlore.dev>
In-Reply-To: <264552.rc1441017758@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.rc1441017758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441083118
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchdogd/package.nix b/pkgs/by-name/wa/watchdogd/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "watchdogd";
> +  version = "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "troglobit";
> +    repo = "watchdogd";
> +    rev = version;

Sounds fine by me. It's trivial to fix it up, if it ever becomes an issue again or if someone makes a treewide pr.

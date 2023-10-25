From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 14:56:52 +0000
Message-ID: <263242.rc1371913013@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1371910626@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1371910626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1371913013
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  format = "other";
> +
> +  sourceRoot = "source/source";
> +  src = fetchFromGitLab {
> +    owner = "zehkira";
> +    repo = "monophony";
> +    rev = "v${version}";
> +    hash = "sha256-vAX9ac706fKVYW1jjgUJ2GvGRWeytYfgf7Lal+gEm04=";

it's an FOD, you must always blank the hash manually when updating version

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Fri, 19 Jul 2024 10:42:52 +0000
Message-ID: <317333.rc1684194215@nixpkgs.nixlore.dev>
In-Reply-To: <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev> <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#discussion_r1684194215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildNpmPackage,
> +  fetchNpmDeps,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "node-client";
> +  version = "5.1.1-dev.0";

I think you can push a new tag named like that to the source repo, right?

Otherwise we would need to convert it to 5.1.0-unstable-XXXX-XX-XX and fill in the date of the commit.

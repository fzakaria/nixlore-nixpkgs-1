From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen: init at 6.2.2501
Date: Fri, 07 Mar 2025 03:32:16 +0000
Message-ID: <387788.rc1984396849@nixpkgs.nixlore.dev>
In-Reply-To: <387788.patch.1246f9f50fa3@nixpkgs.nixlore.dev>
References: <387788@nixpkgs.nixlore.dev> <387788.patch.1246f9f50fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387788#discussion_r1984396849
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ngsolve";
> +    repo = "netgen";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-l9XzyiPqKfGmaRjsNgmRAI1hJt2jMC0ophu6PfTz3KI=";
> +    # required for generating version file via git describe
> +    leaveDotGit = true;

Please patch it out.

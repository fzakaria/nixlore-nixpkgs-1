From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop copumpkin from maintainers
Date: Sun, 23 Mar 2025 15:40:07 +0000
Message-ID: <392354.rc2009148214@nixpkgs.nixlore.dev>
In-Reply-To: <392354.patch.5d48f441192a@nixpkgs.nixlore.dev>
References: <392354@nixpkgs.nixlore.dev> <392354.patch.5d48f441192a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392354#discussion_r2009148214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -183,9 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/apple-oss-distributions/xar";
>      description = "An easily extensible archive format";
>      license = lib.licenses.bsd3;
> -    maintainers =
> -      lib.teams.darwin.members
> -      ++ lib.attrValues { inherit (lib.maintainers) copumpkin tie; };
> +    maintainers = lib.teams.darwin.members ++ lib.attrValues { inherit (lib.maintainers) tie; };

This is really ugly but we are not going to refactor it in this PR.

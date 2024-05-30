From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgen: init at 0-unstable-2023-07-02
Date: Thu, 30 May 2024 06:31:45 +0000
Message-ID: <313991.rc1620034057@nixpkgs.nixlore.dev>
In-Reply-To: <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
References: <313991@nixpkgs.nixlore.dev> <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313991#discussion_r1620034057
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgen/package.nix b/pkgs/by-name/xg/xgen/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +
> +buildGoModule rec {
> +  pname = "xgen";
> +
> +  # This is a pseudoversion including the fetch date and git hash.
> +  # The upstream project does not provide official releases or version tags.
> +  version = "v0.0.0-20240523172100-db840e1a460537cf4f90c2a88cffe11ef354dd9f";

> Example: Given a project that has no tags / released versions at all, or applies versionless tags like latest or YYYY-MM-DD-Build, a commit authored on March 15, 2022 would have version = "0-unstable-2022-03-15".

https://github.com/NixOS/nixpkgs/blob/77874773a16d1c0507ee6a37c83a2da10bc2a276/pkgs/README.md?plain=1#L357

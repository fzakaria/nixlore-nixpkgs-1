From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengv: init at 0-unstable-2020-08-06
Date: Sun, 10 Mar 2024 14:23:10 +0000
Message-ID: <293265.rc1518866165@nixpkgs.nixlore.dev>
In-Reply-To: <293265.patch.431a9ea23c90@nixpkgs.nixlore.dev>
References: <293265@nixpkgs.nixlore.dev> <293265.patch.431a9ea23c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293265#discussion_r1518866165
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengv/package.nix b/pkgs/by-name/op/opengv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    eigen
> +  ];
> +
> +  cmakeFlakes = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];
> +
> +  meta = with lib; {

Consider:
- removing the `with lib;`
- sort attributes alphabetically
- add `meta.mainProgram`

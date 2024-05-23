From: "imalsogreg" <imalsogreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgen: init at 0-unstable-2023-07-02
Date: Thu, 23 May 2024 17:05:06 +0000
Message-ID: <313991.rc1612045087@nixpkgs.nixlore.dev>
In-Reply-To: <313991.rc1611895058@nixpkgs.nixlore.dev>
References: <313991@nixpkgs.nixlore.dev> <313991.rc1611895058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313991#discussion_r1612045087
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xgen/default.nix b/pkgs/development/tools/xgen/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # This is a pseudoversion including the fetch date and git hash.
> +  # The upstream project does not provide official releases or version tags.
> +  version = "v0.0.0-20240523172100-db840e1a460537cf4f90c2a88cffe11ef354dd9f";
> +
> +  src = fetchFromGitHub {
> +    owner = "xuri";
> +    repo = pname;

Fixed, thank you.

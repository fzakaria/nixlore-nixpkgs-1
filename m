From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: init at 0.1.0
Date: Sun, 04 Feb 2024 12:38:15 +0000
Message-ID: <286243.rc1477305205@nixpkgs.nixlore.dev>
In-Reply-To: <286243.patch.8dde3a1788f1@nixpkgs.nixlore.dev>
References: <286243@nixpkgs.nixlore.dev> <286243.patch.8dde3a1788f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286243#discussion_r1477305205
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ml-explore/mlx";
> +    description = "An array framework for Apple silicon";
> +    changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
> +    license = licenses.mit;
> +    platforms = [ "aarch64-darwin" ];

Doesn't work on new Apple?

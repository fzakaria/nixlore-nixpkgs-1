From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 10 Jan 2024 08:13:54 +0000
Message-ID: <279879.rc1447021823@nixpkgs.nixlore.dev>
In-Reply-To: <279879.rc1446833913@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev> <279879.rc1446833913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#discussion_r1447021823
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dploot/default.nix b/pkgs/development/python-modules/dploot/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # No tests
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/zblurx/dploot";
> +    description = "DPAPI looting remotely in Python";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

Done.

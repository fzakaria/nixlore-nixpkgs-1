From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 10 Jan 2024 03:08:58 +0000
Message-ID: <279879.rc1446833913@nixpkgs.nixlore.dev>
In-Reply-To: <279879.patch.cf50dc922908@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev> <279879.patch.cf50dc922908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#discussion_r1446833913
X-GitHub-Login: mweinelt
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

All python libraries should be maintained by the one introducing them, which would be @vncsb, who requires them for netexec.

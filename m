From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: developer docs for extensions
Date: Fri, 28 Jun 2024 11:12:29 +0000
Message-ID: <322974.rc1658526742@nixpkgs.nixlore.dev>
In-Reply-To: <322974.patch.0e2649ddc8ca@nixpkgs.nixlore.dev>
References: <322974@nixpkgs.nixlore.dev> <322974.patch.0e2649ddc8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322974#discussion_r1658526742
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/README.md b/pkgs/tools/admin/azure-cli/README.md
> @@ -0,0 +1,101 @@
> [...]
> +```
> +
> +Check if the desired functionality was added.
> +
> +You can check if the extensions was recognized by running:
> +
> +```sh
> +az extension list

:wrench: Should be `./result/bin/az`, otherwise the user might call their already installed `azure-cli` installation.

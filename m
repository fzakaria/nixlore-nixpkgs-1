From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: developer docs for extensions
Date: Fri, 28 Jun 2024 11:11:11 +0000
Message-ID: <322974.rc1658525531@nixpkgs.nixlore.dev>
In-Reply-To: <322974.patch.0e2649ddc8ca@nixpkgs.nixlore.dev>
References: <322974@nixpkgs.nixlore.dev> <322974.patch.0e2649ddc8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322974#discussion_r1658525531
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/README.md b/pkgs/tools/admin/azure-cli/README.md
> @@ -0,0 +1,101 @@
> [...]
> +* Replace the version in `url` with `${version}`.
> +* The json output `requirements` must be transformed into `propagetedBuildInputs`.
> +* If `license` is `"MIT"`, it can be left out in the nix expression, as the builder defaults to that license.
> +* Add yourself as maintainer in `meta.maintainers`.
> +
> +### Testing extensions
> +
> +You can build azure-cli with an extension on the command line by running the following command:

:question: Clarify that this command needs to be executed in the root of the repository?

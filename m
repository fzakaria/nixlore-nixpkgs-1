From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add: bdt (boring data tool)
Date: Tue, 28 May 2024 12:02:33 +0000
Message-ID: <297786.rc1617121022@nixpkgs.nixlore.dev>
In-Reply-To: <297786.patch.17cb55edc64a@nixpkgs.nixlore.dev>
References: <297786@nixpkgs.nixlore.dev> <297786.patch.17cb55edc64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297786#discussion_r1617121022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bd/bdt/package.nix b/pkgs/by-name/bd/bdt/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoHash = "sha256-4KrFhchoIB2N89m7HrL0xj2Z+u/6/6Onxa2wIAX18Io=";
> +
> +  meta = {
> +    description = "boring data tool. A CLI tool to query parquet, json and avro files";
> +    homepage = "https://github.com/datafusion-contrib/bdt";
> +    license = lib.licenses.asl20;
> +    mainProgram = "bdt";
> +    maintainers = [];

We really should set this.

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.

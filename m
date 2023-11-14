From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: commit header convention for documentation changes
Date: Tue, 14 Nov 2023 04:23:40 +0000
Message-ID: <263059.rc1391966917@nixpkgs.nixlore.dev>
In-Reply-To: <263059.patch.e93a3d7b5860@nixpkgs.nixlore.dev>
References: <263059@nixpkgs.nixlore.dev> <263059.patch.e93a3d7b5860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263059#discussion_r1391966917
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -512,34 +514,19 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
>    Add the commit before those making changes to the package or module.
>    See [Nixpkgs Maintainers](./maintainers/README.md) for details.
> 
> +- Make sure you read about any commit conventions specific to the area you're touching. See:
> +  - [Commit conventions](./pkgs/README.md#commit-conventions) for Nixpkgs.
> +  - [Commit conventions](./lib/README.md#commit-conventions) for Nixpkgs libs.
> +  - [Commit conventions](./nixos/README.md#commit-conventions) for NixOS.
> +  - [Commit conventions](./doc/README.md#commit-conventions) for Nixpkgs docs.

Let's mainly use directory names when possible.

```suggestion
  - [Commit conventions](./pkgs/README.md#commit-conventions) for changes to `pkgs`.
  - [Commit conventions](./lib/README.md#commit-conventions) for changes to `lib`.
  - [Commit conventions](./nixos/README.md#commit-conventions) for changes to `nixos`.
  - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
```

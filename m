From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 07:51:05 +0000
Message-ID: <421104.rc2176709228@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2176336545@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2176336545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2176709228
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -502,27 +498,24 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
>  - Make sure you read about any commit conventions specific to the area you're touching.
>    See:
> -  - [Commit conventions](./pkgs/README.md#commit-conventions) for changes to `pkgs`.
> +  - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
>    - [Commit conventions](./lib/README.md#commit-conventions) for changes to `lib`.
>    - [Commit conventions](./nixos/README.md#commit-conventions) for changes to `nixos`.
> -  - [Commit conventions](./doc/README.md#commit-conventions) for changes to `doc`, the Nixpkgs manual.
> +  - [Commit conventions](./pkgs/README.md#commit-conventions) for changes to `pkgs`.

Yes, across multiple contributors, this could be a "hot path". But for a single contributor reading the guidelines? Alphabetical is predictable - and in the same order as those in the "overview" section (by now).

Every other order is really kind of arbitrary, even if we put pkgs on top.

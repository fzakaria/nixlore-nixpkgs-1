From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 03:27:58 +0000
Message-ID: <421104.rc2176336545@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2176336545
X-GitHub-Login: pbsds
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

I get that this is alphabetical, but `pkgs/` is the hot path and should IMO be on top.

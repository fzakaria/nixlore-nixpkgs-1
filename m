From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Wed, 08 Nov 2023 00:52:10 +0000
Message-ID: <261732.rc1385811964@nixpkgs.nixlore.dev>
In-Reply-To: <261732.patch.e07e80e8419f@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev> <261732.patch.e07e80e8419f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#discussion_r1385811964
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -187,6 +188,24 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +  Create a file set from a filtered local source as produced by the `lib.sources` functions.
> +  This does not import anything into the store.
> +
> +  Type:
> +    fromSource :: SourceLike -> FileSet
> +
> +  Example:
> +    fromSource (lib.sources.cleanSource ./.)

The example in the PR description is also relevant, because it shows a bit of integration.

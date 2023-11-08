From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Wed, 08 Nov 2023 20:22:50 +0000
Message-ID: <261732.rc1387160099@nixpkgs.nixlore.dev>
In-Reply-To: <261732.rc1385815437@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev> <261732.rc1385815437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#discussion_r1387160099
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -187,6 +188,24 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +  Type:
> +    fromSource :: SourceLike -> FileSet
> +
> +  Example:
> +    fromSource (lib.sources.cleanSource ./.)
> +  */
> +  fromSource = source:
> +    if ! source._isLibCleanSourceWith or false || ! source ? origSrc || ! source ? filter then

Done now!

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset`: Add overview docs
Date: Sun, 19 Nov 2023 22:44:25 +0000
Message-ID: <268408.rc1398509973@nixpkgs.nixlore.dev>
In-Reply-To: <268408.rc1398495216@nixpkgs.nixlore.dev>
References: <268408@nixpkgs.nixlore.dev> <268408.rc1398495216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268408#discussion_r1398509973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -3,10 +3,39 @@
> [...]
>  
> -  See the [function reference](#sec-functions-library-fileset) for function-specific documentation.
> +  ## Overview {#sec-fileset-overview}
> +
> +  Basics:
> +  - [Implicit coercion from paths to file sets](#sec-fileset-path-coercion)
> +  - [`lib.fileset.trace`](#function-library-lib.fileset.trace)/[`lib.fileset.traceVal`](#function-library-lib.fileset.trace):
> +    Pretty-print file sets for debugging.

Sounds good, done!

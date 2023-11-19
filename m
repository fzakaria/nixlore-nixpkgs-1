From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset`: Add overview docs
Date: Sun, 19 Nov 2023 21:12:45 +0000
Message-ID: <268408.rc1398495216@nixpkgs.nixlore.dev>
In-Reply-To: <268408.patch.4164b1c47e55@nixpkgs.nixlore.dev>
References: <268408@nixpkgs.nixlore.dev> <268408.patch.4164b1c47e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268408#discussion_r1398495216
X-GitHub-Login: fricklerhandwerk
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

```suggestion
  - [`lib.fileset.trace`](#function-library-lib.fileset.trace)/[`lib.fileset.traceVal`](#function-library-lib.fileset.trace)

    Pretty-print file sets for debugging.
```

You may want to add an actual paragraph under each list item. Currently the text will flow in the same line, which may make for a clunky reading experience, especially if you ever want to add a second sentence.

From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: builder.pl: use signature and move the `ignoreSingleFileOutputs` parameter after the collision-related ones
Date: Wed, 11 Dec 2024 17:34:03 +0000
Message-ID: <364203.rc1880626758@nixpkgs.nixlore.dev>
In-Reply-To: <364203.patch.a3d0d19bb8bf@nixpkgs.nixlore.dev>
References: <364203@nixpkgs.nixlore.dev> <364203.patch.a3d0d19bb8bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364203#discussion_r1880626758
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -1,6 +1,7 @@
>  #! @perl@ -w
>  
>  use strict;

```suggestion
use v5.40;
```
Using `v5.40` also enables strict, and requires that version (or later) of perl, and enables other features like `try/catch`, `say` etc.

Not strictly needed for this PR of course - so feel free to not include this suggestion.

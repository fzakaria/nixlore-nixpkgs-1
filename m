From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: add online passthru.tests.biber-compatibility
Date: Wed, 03 Jan 2024 15:06:31 +0000
Message-ID: <278410.rc1440559559@nixpkgs.nixlore.dev>
In-Reply-To: <278410.rc1440520195@nixpkgs.nixlore.dev>
References: <278410@nixpkgs.nixlore.dev> <278410.rc1440520195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278410#discussion_r1440559559
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/tests.nix b/pkgs/tools/typesetting/tectonic/tests.nix
> @@ -0,0 +1,88 @@
> [...]
> +        the `tectonic` derivation is updated.
> +      */
> +      inherit (emptyFile)
> +        outputHashAlgo
> +        outputHashMode
> +        outputHash
> +        ;
> +      preferLocalBuild = true;

```suggestion
```
Ah, this is copied from https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders/default.nix without a full understanding. Now I think it should better be removed

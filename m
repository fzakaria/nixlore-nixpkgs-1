From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i2p: cleanup and build jbigi from source
Date: Mon, 08 Apr 2024 14:21:24 +0000
Message-ID: <266109.rc1555929260@nixpkgs.nixlore.dev>
In-Reply-To: <266109.patch.a09ac6605320@nixpkgs.nixlore.dev>
References: <266109@nixpkgs.nixlore.dev> <266109.patch.a09ac6605320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266109#discussion_r1555929260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
> @@ -1,60 +1,98 @@
> [...]
> +    # When this variable exists we can build the .so files only.
> +    export DEBIANVERSION=1
> +    pushd core/c/jcpuid
> +    ./build.sh
> +    popd
> +    pushd core/c/jbigi
> +    ./build_jbigi.sh dynamic
> +    ls

```suggestion
```

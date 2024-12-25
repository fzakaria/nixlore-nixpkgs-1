From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x32edit,m32edit: 4.1 -> 4.3
Date: Wed, 25 Dec 2024 21:28:58 +0000
Message-ID: <368081.rc1897480999@nixpkgs.nixlore.dev>
In-Reply-To: <368081.patch.c5ef1d68ae1e@nixpkgs.nixlore.dev>
References: <368081@nixpkgs.nixlore.dev> <368081.patch.c5ef1d68ae1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368081#discussion_r1897480999
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midas/gen-deps b/pkgs/applications/audio/midas/gen-deps
> @@ -0,0 +1,3 @@
> +#!/bin/sh -eu
> +deps=$(nix-build --no-link -A x32edit.deps ../../../..)

```suggestion
cd "$(dirname "$0")"
deps=$(nix-build --no-link -A x32edit.deps ../../../..)
```

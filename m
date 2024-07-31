From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: add wrapper script and setup hook
Date: Wed, 31 Jul 2024 12:25:36 +0000
Message-ID: <331152.rc1698421873@nixpkgs.nixlore.dev>
In-Reply-To: <331152.patch.900e85409e41@nixpkgs.nixlore.dev>
References: <331152@nixpkgs.nixlore.dev> <331152.patch.900e85409e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331152#discussion_r1698421873
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh b/pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh
> @@ -0,0 +1,3 @@
> +#!/bin/sh

Should we use `writeShellScriptBin`?

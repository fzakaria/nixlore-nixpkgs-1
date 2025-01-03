From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpraWithNvenc: add nvjpeg support
Date: Fri, 03 Jan 2025 01:48:06 +0000
Message-ID: <370396.rc1901413285@nixpkgs.nixlore.dev>
In-Reply-To: <370396.patch.941f3d430aa1@nixpkgs.nixlore.dev>
References: <370396@nixpkgs.nixlore.dev> <370396.patch.941f3d430aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370396#discussion_r1901413285
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -5,10 +5,12 @@
> [...]
>    writeText,
>    wrapGAppsHook3,
> +  config,
>    withNvenc ? false,
>    atk,
>    cairo,
>    cudatoolkit,
> +  cudaPackages ? { },

no need to pass a default parameter

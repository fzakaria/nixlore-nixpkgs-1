From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpraWithNvenc: add nvjpeg support
Date: Fri, 03 Jan 2025 01:50:27 +0000
Message-ID: <370396.rc1901414001@nixpkgs.nixlore.dev>
In-Reply-To: <370396.rc1901413567@nixpkgs.nixlore.dev>
References: <370396@nixpkgs.nixlore.dev> <370396.rc1901413567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370396#discussion_r1901414001
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -5,10 +5,12 @@
>    runCommand,
>    writeText,
>    wrapGAppsHook3,
> +  config,

With your example, yes. However, I got rid of it, so no. Just to keep things familiar, I won't use automatic CUDA detection, but keep xpraWithNvenc as a standalone pkg.

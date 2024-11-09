From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sat, 09 Nov 2024 08:50:51 +0000
Message-ID: <354700.rc1835319420@nixpkgs.nixlore.dev>
In-Reply-To: <354700.patch.50998dc7eb66@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev> <354700.patch.50998dc7eb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1835319420
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlmsg/README.md b/pkgs/by-name/dw/dwlmsg/README.md
> @@ -0,0 +1,16 @@
> +This package depends on DWL being built with the IPC patch found at https://codeberg.org/dwl/dwl-patches/raw/commit/d235f0f88ed069eca234da5a544fb1c6e19f1d33/patches/ipc/ipc.patch

if this package does not build without patch shouldn't this be part of the package.nix 

see: pkgs/applications/audio/jackmix/default.nix as example or grep for fetchpatch for more examples

From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Fri, 08 Nov 2024 13:39:21 +0000
Message-ID: <353783.rc1834422470@nixpkgs.nixlore.dev>
In-Reply-To: <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev> <353783.patch.19ce591f4e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#discussion_r1834422470
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -0,0 +1,79 @@
> +{
> +  lib,
> +  stdenv,

The `stdenv` input is unused and can be removed.

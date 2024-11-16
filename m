From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rust-analyzer-unwrapped: 2024-09-02 -> 2024-11-11
Date: Sat, 16 Nov 2024 22:31:31 +0000
Message-ID: <354304.rc1845252005@nixpkgs.nixlore.dev>
In-Reply-To: <354304.rc1845235661@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev> <354304.rc1845235661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304#discussion_r1845252005
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -1,30 +1,41 @@
> [...]
> -, nix-update-script
> +{
> +  lib,
> +  stdenv,
> +  callPackage,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  CoreServices,

I can do that, I didn't at first because I wasn't sure if you'd be concerned about the signature change during the end of the release cycle.

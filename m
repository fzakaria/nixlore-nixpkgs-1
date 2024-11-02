From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 16:33:53 +0000
Message-ID: <353157.rc1826598407@nixpkgs.nixlore.dev>
In-Reply-To: <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1826598407
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "asmc";
> +  version = "2.36.02";

Needs a note on how the project is versioned oddly.
Not using tags and having several commits with the same "version" message

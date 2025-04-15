From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] liblzf: init at 3.6
Date: Tue, 15 Apr 2025 08:52:29 +0000
Message-ID: <385666.rc2044017963@nixpkgs.nixlore.dev>
In-Reply-To: <385666.rc2041869579@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev> <385666.rc2041869579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666#discussion_r2044017963
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "liblzf";
> +  version = "3.6";
> +  shlib_version = "1:0:0"; # for libtool
> +
> +  # used for changelog
> +  cvsTag = "rel-${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";

Resolved in 05221c935ab2ade0d6c328caed2032bc6d8e09d0 :)

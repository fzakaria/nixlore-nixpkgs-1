From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink-solver: init at 1.0.0
Date: Fri, 04 Oct 2024 12:06:03 +0000
Message-ID: <345703.rc1787616497@nixpkgs.nixlore.dev>
In-Reply-To: <345703.rc1787597311@nixpkgs.nixlore.dev>
References: <345703@nixpkgs.nixlore.dev> <345703.rc1787597311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345703#discussion_r1787616497
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oink-solver/package.nix b/pkgs/by-name/oi/oink-solver/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  lace,
> +  boost,
> +  build-extra-tools ? false,
> +  doCheck ? false,

The extra tools are false by default, mirroring the upstream repo's default. I disabled the checks by default as they use a lot of memory (my 16GiB machine instantly ran out of memory).

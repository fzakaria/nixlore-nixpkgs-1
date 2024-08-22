From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ngscopeclient (scopehal-apps) oscilloscope software and FFTS fast fourier transform library as a package
Date: Thu, 22 Aug 2024 23:06:30 +0000
Message-ID: <296816.rc1728025054@nixpkgs.nixlore.dev>
In-Reply-To: <296816.patch.572aeff05d85@nixpkgs.nixlore.dev>
References: <296816@nixpkgs.nixlore.dev> <296816.patch.572aeff05d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296816#discussion_r1728025054
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffts/default.nix b/pkgs/development/libraries/ffts/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, cmake, git, lib, fetchFromGitHub,
> +  ... }:

The `...` isn't necessary.

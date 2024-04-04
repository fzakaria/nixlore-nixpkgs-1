From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Thu, 04 Apr 2024 06:41:56 +0000
Message-ID: <301350.rc1551014534@nixpkgs.nixlore.dev>
In-Reply-To: <301350.r1978865301@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.r1978865301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1551014534
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-attrs.nix b/pkgs/build-support/substitute/substitute-attrs.nix
> @@ -0,0 +1,40 @@
> +{ lib, substitute }:
> +
> +/*
> +  This is a wrapper around `substitute` in the stdenv, designed to be as easy to use as
> +  `substituteAll` but have fewer pitfalls.

Good pitch, but this is reference documentation, so it'd be better to just tell the audience what it does. (no suggestion; details tbd?)

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Sun, 04 Aug 2024 05:34:17 +0000
Message-ID: <301350.rc1703061631@nixpkgs.nixlore.dev>
In-Reply-To: <301350.rc1551019669@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.rc1551019669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1703061631
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-attrs.nix b/pkgs/build-support/substitute/substitute-attrs.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +/*
> +  This is a wrapper around `substitute` in the stdenv, designed to be as easy to use as
> +  `substituteAll` but have fewer pitfalls.
> +
> +  Attribute arguments:
> +
> +  - `srcOrAttrs`: either the path to the file to substitute, or an attrset that fits into `substitute`

I took Silvan's text.

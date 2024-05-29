From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringfairy: init at 0.1.2-unstable-2024-05-11
Date: Wed, 29 May 2024 14:30:36 +0000
Message-ID: <315199.rc1618999307@nixpkgs.nixlore.dev>
In-Reply-To: <315199.rc1618934096@nixpkgs.nixlore.dev>
References: <315199@nixpkgs.nixlore.dev> <315199.rc1618934096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315199#discussion_r1618999307
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringfairy/package.nix b/pkgs/by-name/ri/ringfairy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  stdenv,
> +  darwin,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "ringfairy";
> +  version = "unstable-2024-05-11";

I don't think that applies here. I actually wouldn't normally be using `unstable-` here in the first place since it *does* have actual releases, the only reason is that the commit that added a lockfile hasn't been released yet so this is one commit after the latest release.

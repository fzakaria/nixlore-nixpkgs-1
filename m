From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] releaseTools, vmTools: remove old builders
Date: Thu, 17 Jul 2025 23:11:10 +0000
Message-ID: <423355.rc2214470070@nixpkgs.nixlore.dev>
In-Reply-To: <423355.patch.828aa55f163c@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev> <423355.patch.828aa55f163c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355#discussion_r2214470070
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -803,96 +641,8 @@ rec {
> [...]
> -        packages = packages ++ extraPackages;
> -      }) { inherit fetchurl; };
> -    };
> -
> -  /*
> -    Like `rpmClosureGenerator', but now for Debian/Ubuntu releases
> +    closure of a set of top-level deb packages from the
> +    `primary.xml.gz' file of a Debian/Ubuntu release.

`primary.xml.gz` is an RPM thing, so this comment can’t be correct.

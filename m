From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgraph-cli: init a 1.9.0
Date: Wed, 13 Nov 2024 20:48:11 +0000
Message-ID: <314619.rc1841140069@nixpkgs.nixlore.dev>
In-Reply-To: <314619.rc1841093771@nixpkgs.nixlore.dev>
References: <314619@nixpkgs.nixlore.dev> <314619.rc1841093771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314619#discussion_r1841140069
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msgraph-cli/package.nix b/pkgs/by-name/ms/msgraph-cli/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, buildDotnetModule

I think all you need to do is:
1. rebase on master
2. execute `nix-shell` in nixpkgs
3. run `nixfmt yourfile`
